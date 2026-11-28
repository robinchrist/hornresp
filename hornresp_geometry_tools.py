"""Geometry and construction rows from the Hornresp 60.60 design tools."""

from dataclasses import dataclass, replace
from decimal import Decimal, ROUND_HALF_UP, localcontext
from math import atan, ceil, copysign, cos, dist, exp, floor, hypot, inf, isfinite, log, pi, sin, sqrt, tan

from hornresp_chambers import port_end_corrections
from hornresp_design import ReflexPortTuning, find_reflex_port_tuning
from hornresp_driver_conversion import _canonical_decimal
from hornresp_geometry import degrees_to_radians
from hornresp_profiles import le_cleach_profile, profile_radius, profile_volume
from hornresp_rounding import round_r8


def acoustic_path_length(first_center_cm, second_center_cm):
    """Direct separation of prepared acoustic point centers, in centimetres."""
    first, second = tuple(first_center_cm), tuple(second_center_cm)
    if len(first) != len(second) or len(first) not in (2, 3) or not all(map(isfinite, first+second)):
        raise ValueError('Use two finite acoustic centers with matching 2D or 3D coordinates')
    return dist(first, second)


def offset_path_length(axial_gap_cm, extension_cm=0):
    """0xc193b0 axial offset path, with its one-decimal chart setting."""
    if not all(isfinite(v) and v >= 0 for v in (axial_gap_cm, extension_cm)):
        raise ValueError('Offset lengths must be nonnegative and finite')
    return round_r8(axial_gap_cm+extension_cm, 1)


@dataclass(frozen=True)
class DipolePath:
    length_cm: float
    first_leg_cm: float
    second_leg_cm: float


def dipole_path_length(first_area_cm2, second_area_cm2, first_depth_cm, second_depth_cm, *,
                       space_factor=2, folded_baffle=False, open_first=False, open_second=False):
    """0x1180330 automatic dipole path from prepared apertures and depths."""
    factors = {.5: 1.8, 1: 1.6, 2: 1.2, 4: 1.}
    if (space_factor not in factors or
            not all(isfinite(v) and v > 0 for v in (first_area_cm2, second_area_cm2)) or
            not all(isfinite(v) and v >= 0 for v in (first_depth_cm, second_depth_cm))):
        raise ValueError('Use positive aperture areas, nonnegative depths and a native radiation factor')
    factor = factors[space_factor]
    r1 = sqrt(first_area_cm2/pi)*factor
    r2 = sqrt(second_area_cm2/pi)
    if folded_baffle:
        r2 *= factor
    else:
        first_depth_cm = 0 if open_first else first_depth_cm
        second_depth_cm = 0 if open_second else second_depth_cm
    radius = max(r1, r2)
    proximity = 1.136-.19/(1.14+(first_depth_cm+second_depth_cm)/radius)
    threshold = radius*(proximity-.308*exp(.455*(r2/radius)**2))
    full = radius*(proximity-.308*exp(.455))

    def leg(depth):
        total = depth+full
        if depth > threshold:
            return total
        return threshold+(depth/threshold)*(total-threshold)

    first, second = leg(first_depth_cm), leg(second_depth_cm)
    return DipolePath(round_r8(first+second, 1), first, second)


def _positions(length, increment):
    if not isfinite(increment) or increment <= 0:
        raise ValueError('Export increment must be positive and finite')
    for i in range(ceil(length/increment)+2):
        x = min(i*increment, length)
        yield x
        if x == length:
            break


def _export_rows(header, rows, delimiter, decimal):
    if decimal not in ('.', ',') or delimiter not in ('csv', 'tsv'):
        raise ValueError('Select csv or tsv and a decimal point or comma')
    separator = '\t' if delimiter == 'tsv' else ';' if decimal == ',' else ','
    lines = [separator.join(header), '']
    lines.extend(separator.join(value if isinstance(value, str) else _construction_decimal(value, decimal)
                                for value in row) for row in rows)
    return '\r\n'.join(lines)+'\r\n'


def _construction_decimal(value, decimal, digits=6):
    if value == 0:
        return '0'+decimal+'0'*digits
    canonical = _canonical_decimal(abs(value))
    with localcontext() as context:
        context.prec = max(32, canonical.adjusted()+digits+3)
        rounded = canonical.quantize(Decimal(1).scaleb(-digits), rounding=ROUND_HALF_UP)
    sign = '-' if value < 0 and rounded else ''
    return sign+format(rounded, 'f').replace('.', decimal)


@dataclass(frozen=True)
class ThroatAdaptor:
    entry_diameter_mm: float
    exit_diameter_mm: float
    entry_angle_degrees: float
    exit_angle_degrees: float
    length_mm: float
    arc_radius_mm: float | None

    def profile(self, increment_mm=None):
        """Rows of axial mm, area mm², radius mm and tangent degrees."""
        r1, r2 = self.entry_diameter_mm/2, self.exit_diameter_mm/2
        length, radius = self.length_mm, self.arc_radius_mm
        if increment_mm is None:
            inc = min((10.0**order*multiple / 100
                       for order in range(4, -2, -1) for multiple in (5, 2, 1)
                       if length <= 10.0**order*multiple), default=1000)
            if length == inc:
                positions = (0, length)
            else:
                positions = tuple(_positions(length, inc))
        else:
            positions = tuple(_positions(length, increment_mm))
        if radius is None:
            return tuple((x, pi*r**2, r, self.entry_angle_degrees)
                         for x in positions for r in (r1+(r2-r1)*x/length,))
        half_chord = hypot(r2-r1, length)/2
        radial_offset = sqrt(max(0, radius**2-half_chord**2))
        sign = 1 if self.entry_angle_degrees < self.exit_angle_degrees else -1
        center_x = length/2-sign*radial_offset*(r2-r1)/(2*half_chord)
        center_r = (r1+r2)/2+sign*radial_offset*length/(2*half_chord)
        rows = []
        for x in positions:
            dy = sqrt(max(0, radius**2-(x-center_x)**2))
            r = center_r-sign*dy
            angle = atan(sign*(x-center_x)/dy)/pi*180
            if x == 0:
                r, angle = r1, self.entry_angle_degrees
            elif x == length:
                r, angle = r2, self.exit_angle_degrees
            rows.append((x, pi*r**2, r, angle))
        return tuple(rows)

    def export(self, *, delimiter='tsv', decimal='.', increment_mm=None):
        return _export_rows(('Length (mm)', 'Area (sq mm)', 'Radius (mm)', 'Angle (deg)'),
                            self.profile(increment_mm), delimiter, decimal)


def design_throat_adaptor(entry_diameter_mm, exit_diameter_mm, entry_angle_degrees, exit_angle_degrees):
    """Minimum-length circular arc from Designer arithmetic 0x4c0280."""
    values = (entry_diameter_mm, exit_diameter_mm, entry_angle_degrees, exit_angle_degrees)
    if not all(map(isfinite, values)) or not 0 < entry_diameter_mm < exit_diameter_mm:
        raise ValueError('Throat adaptor requires finite values and an exit larger than its positive entry')
    if not all(-90 < angle < 90 for angle in values[2:]):
        raise ValueError('Tangent angles must be between −90° and 90°')
    a1, a2 = (degrees_to_radians(angle) for angle in values[2:])
    sine_sum = sin(a1)+sin(a2)
    if sine_sum <= 0:
        raise ValueError('Tangent angles must admit an expanding forward transition')
    scale = (exit_diameter_mm/2-entry_diameter_mm/2)/sine_sum
    length = scale*(cos(a1)+cos(a2))
    radius = None if a1 == a2 else scale*tan((pi-abs(a2-a1))/2)
    return ThroatAdaptor(*values, length, radius)


@dataclass(frozen=True)
class RectangularPortTube:
    height_cm: float
    width_cm: float
    length_cm: float
    simulation_area_cm2: float
    simulation_length_cm: float
    volume_litres: float


def rectangular_port_tube(*, height_cm=None, width_cm=None, length_cm=None,
                          simulation_area_cm2=None, simulation_length_cm=None):
    """0x10ad7e0 port geometry from either simulation or physical dimensions."""
    from_simulation = simulation_area_cm2 is not None or simulation_length_cm is not None
    if from_simulation:
        if length_cm is not None or (height_cm is None) == (width_cm is None):
            raise ValueError('Enter either height or width with the two simulation dimensions')
        values = (simulation_area_cm2, simulation_length_cm, height_cm if width_cm is None else width_cm)
    else:
        values = (height_cm, width_cm, length_cm)
    if any(value is None or not isfinite(value) or value <= 0 for value in values):
        raise ValueError('Port tube dimensions must be positive and finite')
    if from_simulation:
        if height_cm is None:
            height_cm = simulation_area_cm2/width_cm
        else:
            width_cm = simulation_area_cm2/height_cm
    else:
        simulation_area_cm2 = height_cm*width_cm
    short, long = min(height_cm, width_cm)/2, max(height_cm, width_cm)/2
    ratio = short/long
    diagonal = sqrt(1+ratio**2)
    rectangular = short*((2/(3*pi))*(ratio+(1-diagonal**3)/ratio**2)
                         +(2/pi)*log(ratio+diagonal)/ratio+log((diagonal+1)/ratio))
    radiation, inner = port_end_corrections(simulation_area_cm2, 2, True)
    correction = radiation+inner-rectangular
    if from_simulation:
        length_cm = simulation_length_cm+correction
    else:
        simulation_length_cm = length_cm-correction
    if min(simulation_length_cm, length_cm) <= 0:
        raise ValueError('The equivalent port length is not positive')
    return RectangularPortTube(height_cm, width_cm, length_cm, simulation_area_cm2,
                               simulation_length_cm, simulation_area_cm2*length_cm/1000)


def tube_tuning_frequency(driver, volume_litres, port_area_cm2, port_length_cm, **options) -> ReflexPortTuning:
    """Helmholtz resonance from an entered port length, through the native dip search."""
    if not isfinite(port_length_cm) or port_length_cm <= 0:
        raise ValueError('Port length must be positive and finite')
    if options.get('space_factor') == 0:
        options = {**options, 'space_factor': 4}
    return find_reflex_port_tuning(driver.area_cm2, driver.moving_mass_g, driver.compliance,
        driver.force_factor, driver.resistance, driver.mechanical_resistance, driver.inductance_mh,
        volume_litres, port_area_cm2, port_length_cm, lossy_inductance=driver.lossy_inductance, **options)


def design_tube_length(driver, volume_litres, port_area_cm2, frequency_hz, **options):
    """Inverse 0xff0f80 bracket, stopped at 0.001 cm and rounded to 0.01 cm."""
    if not all(isfinite(v) and v > 0 for v in (volume_litres, port_area_cm2, frequency_hz)):
        raise ValueError('Volume, port area, and target frequency must be positive and finite')
    speed = options.get('sound_speed_cm_s', 34400.)
    low = 0.
    high = (speed/((2*pi)*frequency_hz))**2*port_area_cm2/(1000*volume_litres) - 1.463*sqrt(port_area_cm2/pi)
    if not isfinite(high) or high <= 0:
        raise ValueError('The target frequency has no positive tube-length bracket')
    for _ in range(256):
        midpoint = (low+high)/2
        trial = tube_tuning_frequency(driver, volume_litres, port_area_cm2, midpoint, **options)
        if trial.frequency_hz < frequency_hz:
            high = midpoint
        else:
            low = midpoint
        if high-low < .001:
            length = round_r8(midpoint, 2)
            if length < .1:
                raise ValueError('The calculated tube is shorter than the native 0.1 cm minimum')
            return length
    raise ValueError('Tube-length search did not converge')


@dataclass(frozen=True)
class HornProfileRow:
    x_cm: float
    area_cm2: float
    radius_cm: float
    angle_degrees: float
    half_width_cm: float | None = None
    half_height_cm: float | None = None
    side_length_cm: float | None = None
    top_length_cm: float | None = None


@dataclass(frozen=True)
class HornSchematicPanel:
    label: str
    horizontal_label: str
    sections: tuple[tuple[tuple[float, float], ...], ...]


@dataclass(frozen=True)
class HornSystemVolume:
    component_litres: tuple[float, ...]
    total_litres: float

    @property
    def title(self):
        detail = 'Infinite' if self.total_litres == inf else (
            _construction_decimal(self.total_litres, '.', 3)+' '+('Litre' if self.total_litres == 1 else 'Litres'))
        return 'Schematic Diagram   System Volume '+detail


def schematic_system_volume(segments=(), *, chamber_litres=(), infinite=False,
                            sound_speed_cm_s=34400., integration_step_cm=1.):
    """Physical section volumes and the native schematic caption total.

    Supply prepared cabinet or duct chamber volumes separately in their
    display order. Each horn segment occupies its own original volume slot.
    """
    segments = (segments,) if hasattr(segments, 'profile') else tuple(segments)
    chambers = tuple(chamber_litres)
    if (len(chambers)+len(segments) > 8 or any(not isfinite(v) or v < 0 for v in chambers)
            or not all(isfinite(v) and v > 0 for v in (sound_speed_cm_s, integration_step_cm))):
        raise ValueError('System volume needs at most eight physical sections and positive preparation constants')
    volumes = []
    for segment in segments:
        flare = 'Con' if segment.profile == 'Cyl' else segment.profile
        parameter = getattr(segment, 'parameter', getattr(segment, 'profile_parameter', None))
        cutoff = getattr(segment, 'cutoff_hz', None)
        volume, _ = profile_volume(flare, segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm,
                                   parameter=parameter, cutoff_hz=cutoff, sound_speed=sound_speed_cm_s,
                                   integration_step=integration_step_cm)
        volumes.append(volume)
    prepared = tuple(round_r8(v, 3) for v in chambers+tuple(volumes))
    total = inf if infinite else round_r8(sum(prepared), 3)
    return HornSystemVolume(prepared, total)


@dataclass(frozen=True)
class HornSchematic:
    shape: str
    profiles: tuple[tuple[HornProfileRow, ...], ...]
    height_flare: bool = False
    petals_per_segment: tuple[int, ...] = ()
    taper_per_segment: tuple[str, ...] = ()

    def panels(self, *, flat=False):
        """Native sectional views and the optional flat construction panels."""
        if self.shape == 'circular':
            fields = (('Diameter Profile', 'x_cm', 'radius_cm'),)
        elif self.shape == 'petal':
            fields = (('Petal Flat Profile', 'side_length_cm', 'half_width_cm'),)
        elif flat:
            fields = (('Side Wall', 'side_length_cm', 'half_height_cm'),
                      ('Top Wall', 'top_length_cm', 'half_width_cm'))
        else:
            fields = (('Width Profile', 'x_cm', 'half_width_cm'),
                      ('Height Profile', 'x_cm', 'half_height_cm'))
            if self.height_flare:
                fields = fields[::-1]
        panels = []
        for label, x_field, y_field in fields:
            sections = tuple(tuple((getattr(row, x_field), getattr(row, y_field)) for row in profile)
                             for profile in self.profiles)
            horizontal = 'Axial length (cm)' if x_field == 'x_cm' else 'Developed length (cm)'
            panels.append(HornSchematicPanel(label, horizontal, sections))
        return tuple(panels)

    def export(self, *, delimiter='tsv', decimal='.'):
        """One positional construction table per segment, with local axial length."""
        sections = []
        for index, profile in enumerate(self.profiles):
            if self.shape == 'rectangular':
                taper = self.taper_per_segment[index] if self.taper_per_segment else 'Con'
                if self.height_flare:
                    header = ('Length (cm)', 'Area (sq cm)', 'Top Len (cm)', 'Width/2 (cm)',
                              'Side Len (cm)', 'Height/2 (cm)', 'Height Flare')
                    rows = ((r.x_cm, r.area_cm2, r.top_length_cm, r.half_width_cm,
                             r.side_length_cm, r.half_height_cm, taper) for r in profile)
                else:
                    header = ('Length (cm)', 'Area (sq cm)', 'Side Len (cm)', 'Height/2 (cm)',
                              'Top Len (cm)', 'Width/2 (cm)', 'Width Flare')
                    rows = ((r.x_cm, r.area_cm2, r.side_length_cm, r.half_height_cm,
                             r.top_length_cm, r.half_width_cm, taper) for r in profile)
            elif self.shape == 'petal':
                header = ('Length (cm)', 'Area (sq cm)', 'Radius (cm)', 'Inradius (cm)',
                          'Side Len (cm)', 'Width/2 (cm)', 'Petals')
                rows = ((r.x_cm, r.area_cm2, hypot(r.half_height_cm, r.half_width_cm),
                         r.half_height_cm, r.side_length_cm, r.half_width_cm,
                         str(self.petals_per_segment[index])) for r in profile)
            else:
                header = ('Length (cm)', 'Area (sq cm)', 'Radius (cm)', 'Angle (deg)')
                rows = ((r.x_cm, r.area_cm2, r.radius_cm, r.angle_degrees) for r in profile)
            sections.append(_export_rows(header, rows, delimiter, decimal))
        return '\r\n'.join(sections)


def exact_le_cleach_profile(throat_area_cm2, cutoff_hz, parameter, *, sound_speed_cm_s=34400.):
    """Generate the native Exact Le Cléac’h table through the 360° lip."""
    if (not all(v is not None and isfinite(v) and v > 0 for v in (throat_area_cm2, cutoff_hz, sound_speed_cm_s))
            or parameter is None or not isfinite(parameter)):
        raise ValueError('Exact Le Cléac’h requires positive throat area, cutoff and sound speed and a finite T')
    step = sound_speed_cm_s / (2000*cutoff_hz)
    rate = 2*pi*cutoff_hz/sound_speed_cm_s
    radius = sqrt(throat_area_cm2/pi)
    x, tangent = 0., 0.
    rows = [HornProfileRow(x, throat_area_cm2, radius, 0.)]
    radial_sum = sine_sum = radial_moment = sine_moment = sine_square_moment = 0.
    for i in range(1, 8192):
        position = i*step*rate
        target = throat_area_cm2/4*((1+parameter)*exp(position)+(1-parameter)*exp(-position))**2
        # The earlier arcs contribute 4*pi*(p*a + p*p*b), where
        # a = radius*half_turn and b = sin(half_turn)*sin(tangent+half_turn).
        # Advance their accumulated lengths p by one step.
        sine_square_moment += 2*step*sine_moment+step**2*sine_sum
        sine_moment += step*sine_sum
        radial_moment += step*radial_sum
        previous_area = throat_area_cm2+4*pi*(radial_moment+sine_square_moment)
        low, high = 0., pi/4
        while high-low >= 1e-13:
            half_turn = (high+low)/2
            curved_radius = radius + step*sin(half_turn)/half_turn*sin(tangent+half_turn)
            if target < previous_area+(2*pi*curved_radius)*(2*step*half_turn):
                high = half_turn
            else:
                low = half_turn
        next_tangent = tangent+2*half_turn
        # The native table stores each midpoint tangent against the preceding
        # axial coordinate, with the first row using the first full turn.
        angle = (next_tangent if i == 1 else (tangent+next_tangent)/2)*180/pi
        rows[-1] = replace(rows[-1], angle_degrees=angle)
        if angle > 360:
            a, b = rows[-2:]
            fraction = (360-a.angle_degrees)/(b.angle_degrees-a.angle_degrees)
            rows[-1] = HornProfileRow(a.x_cm+fraction*(b.x_cm-a.x_cm),
                                      a.area_cm2+fraction*(b.area_cm2-a.area_cm2),
                                      a.radius_cm+fraction*(b.radius_cm-a.radius_cm), 360.)
            return HornSchematic('circular', (tuple(rows),))
        radial = radius*half_turn
        sine = sin(half_turn)*sin(tangent+half_turn)
        radial_sum += radial
        sine_sum += sine
        radial_moment += step*radial
        sine_moment += step*sine
        sine_square_moment += step**2*sine
        tangent = next_tangent
        x += step*cos(tangent)
        radius += step*sin(tangent)
        rows.append(HornProfileRow(x, pi*radius**2, radius, 0.))
    raise ValueError('Exact Le Cléac’h profile did not reach a 360-degree tangent')


def _wall_arcs(first, middle, last):
    """The two local arc estimates of 0xfca120."""
    a, b = dist(first, middle), dist(middle, last)
    x1, y1 = first
    x2, y2 = middle
    x3, y3 = last
    dy = y2-y1
    if not dy:
        return a, b
    ab = y2*y2-y1*y1
    shift = (x3-x2) - (x2-x1)*(y3-y2)/dy
    if abs(shift) <= 1e-14*max(a,b):
        return a, b
    center_x = ((y3*y3-y2*y2)-ab/dy)/(2*shift)
    center_y = (ab-(2*center_x)*(x2-x1))/(2*dy)
    radius = hypot(center_x-x1, center_y-y1)
    if max(a,b) >= 2*radius:
        return a, b
    return tuple(2*atan(chord/(2*sqrt(radius**2-(chord/2)**2)))*radius for chord in (a,b))


def _develop_wall(points):
    """Average the overlapping estimates for each interior wall interval."""
    if len(points) == 2:
        return 0., dist(*points)
    developed = [0.]
    previous = None
    for first, middle, last in zip(points, points[1:], points[2:]):
        incoming, outgoing = _wall_arcs(first, middle, last)
        developed.append(developed[-1]+(incoming if previous is None else (incoming+previous)/2))
        previous = outgoing
    developed.append(developed[-1]+previous)
    return tuple(developed)


def _standard_le_cleach_rows(segment, step, sound_speed):
    """0xfaea90 interpolates the stored wall radius and slope separately."""
    throat, mouth, length = segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm
    model = le_cleach_profile(throat, mouth, segment.cutoff_hz, segment.parameter,
                              mouth_tangent_angle=getattr(segment, 'mouth_tangent_angle', 90),
                              sound_speed=sound_speed)
    points, slopes = model['coordinates'], model['slopes']
    end, maximum = model['mouth_index']-1, model['maximum_x_index']-1
    span_end = min(end, maximum)

    def interpolate(x, indices, returning=False):
        for i in indices:
            if (returning and x > points[i][0]) or (not returning and x < points[i][0]):
                x0, r0 = points[i-1]
                x1, r1 = points[i]
                portion = (x-x0)/(x1-x0)
                return r0+portion*(r1-r0), slopes[i-1]+portion*(slopes[i]-slopes[i-1]), i
        return points[span_end][1], slopes[span_end], span_end

    for x in _positions(length, step):
        if x == length:
            radius = sqrt(mouth/pi) if end <= maximum and mouth else points[span_end][1]
            slope = slopes[span_end]
        else:
            radius, slope, _ = interpolate(x, range(1, span_end+1))
        yield x, pi*radius**2, radius, atan(slope)*180/pi

    if end > maximum:
        tip_x = points[end][0]
        # Resume on the original axial grid after the clamped forward sample.
        index = ceil(length/step)
        x = length if index*step == length else (index-1)*step
        cursor = maximum
        while True:
            x = max(x, tip_x)
            if x == tip_x:
                radius = sqrt(mouth/pi) if mouth else points[end][1]
                slope = slopes[end]
            else:
                # Original return scans from one row before its saved bracket.
                radius, slope, index = interpolate(x, range(max(1, cursor-1), end+1), True)
                cursor = index-1
            yield x, pi*radius**2, radius, 180+atan(slope)*180/pi
            if x == tip_x:
                break
            x -= step


def _spherical_row(throat, cutoff, parameter, sound_speed, x):
    """The native Sph tangent uses a 1e-6 cm backwards generatrix secant."""
    rate = 4*pi*cutoff/sound_speed
    sphere = 4/rate*parameter
    sag = sphere-sqrt(sphere**2-throat/pi)
    low, high = x, log(1/(rate*sag))/rate
    for _ in range(256):
        u = (low+high)/2
        q = sag*exp(rate*u)
        axial = u+sag-q
        if abs(axial-x) < 1e-6:
            q0 = sag*exp(rate*(u-1e-6))
            radius, r0 = sqrt(q*(2*sphere-q)), sqrt(q0*(2*sphere-q0))
            dx = axial-(u-1e-6+sag-q0)
            slope = (radius-r0)/dx if dx else copysign(inf, radius-r0)
            return pi*radius**2, radius, atan(slope)*180/pi
        if axial < x:
            low = u
        else:
            high = u
    raise ValueError('Spherical profile has no convergent native axial solution')


def _construction_rows(segment, profile, step, sound_speed, endpoint_angles):
    throat, mouth, length = segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm
    parameter = getattr(segment, 'parameter', getattr(segment, 'profile_parameter', None))
    cutoff = getattr(segment, 'cutoff_hz', None)
    if profile == 'Lec':
        yield from _standard_le_cleach_rows(segment, step, sound_speed)
        return
    r1, r2 = sqrt(throat/pi), sqrt(mouth/pi)
    if profile == 'Bes' and parameter in (0, 1, 2, 99999):
        profile = {0: 'Cyl', 1: 'Par', 2: 'Con', 99999: 'Exp'}[parameter]
    if profile == 'Hyp' and parameter == 99999.99:
        profile = 'Con'
    if profile in ('Sph', 'Tra') and (cutoff is None or cutoff <= 0 or not isfinite(cutoff)):
        raise ValueError(f'{profile} construction requires a positive cutoff')
    if profile == 'Sph' and (parameter is None or not isfinite(parameter) or parameter <= 0):
        raise ValueError('Sph construction requires a positive T')
    if profile == 'Cyl':
        for x in _positions(length, step):
            yield x, throat, r1, 0.
        return

    for x in _positions(length, step):
        if profile == 'Sph':
            yield x, *_spherical_row(throat, cutoff, parameter, sound_speed, x)
            continue
        radius = profile_radius(profile, throat, mouth, length, x, parameter=parameter,
                                cutoff_hz=cutoff, sound_speed=sound_speed)
        area = pi*radius**2
        if profile == 'Exp':
            rate = log(mouth/throat)/length
            area = throat*exp(x*rate)
            slope = radius*rate/2
        elif profile == 'Par':
            area_rate = (mouth-throat)/length
            area = throat+x*area_rate
            slope = area_rate/(2*pi*radius)
        elif profile == 'Con':
            slope = (r2-r1)/length
        elif profile == 'Bes':
            origin = length/((mouth/throat)**(1/parameter)-1)
            slope = radius*parameter/(2*(origin+x))
        elif profile == 'Hyp':
            a, b, c = parameter+1, -sqrt(4*mouth/throat), 1-parameter
            rate = log((-b+sqrt(b*b-4*a*c))/(2*a))/length
            slope = r1*rate/2*(a*exp(rate*x)-c*exp(-rate*x))
        elif profile == 'Obl':
            entry = tan(degrees_to_radians(parameter))
            coverage_squared = (mouth-throat-2*pi*r1*length*entry)/(pi*length**2)
            slope = (coverage_squared*x+r1*entry)/radius
        elif profile == 'Rad':
            half_chord = hypot(r2-r1, length)/2
            offset = sqrt(parameter**2-half_chord**2)
            center_x = length/2-offset*(r2-r1)/(2*half_chord)
            root = sqrt(max(0, parameter**2-(x-center_x)**2))
            slope = (x-center_x)/root if root else inf
        elif profile == 'Tra':
            rmax = sqrt(floor(pi*(sound_speed/(2*pi*cutoff))**2*100)/100/pi)
            if x == length and mouth > 0:
                area, radius = mouth, r2
            root = sqrt(max(0, rmax**2-radius**2))
            slope = radius/root if root else inf
        else:
            raise ValueError(f'Unknown construction flare {profile}')
        angle = atan(slope)*180/pi
        if endpoint_angles is not None and x in (0, length):
            angle = endpoint_angles[x == length]
        yield x, area, radius, angle


def schematic_profile(segments, *, shape='circular', increment_cm=None,
                      end_widths_cm=None, taper='Con', height_flare=False,
                      petals=None, sound_speed_cm_s=34400., exact_le_cleach=False,
                      endpoint_angles_degrees=None):
    """Sample the horn wall profiles and the flat-panel construction coordinates.

    Accepts the calculator's NativeHornSegment or ProfileHorn records. Widths
    specify the junction widths, or junction heights with height_flare=True.
    A numeric increment applies to each segment, and a sequence selects one
    increment per segment. The default is the 40-interval profile grid.
    Exact Le Cléac’h uses the cutoff-derived native increment and full lip.
    Rad and Tra may supply the two prepared record endpoint angles.
    """
    if hasattr(segments, 'profile'):
        segments = (segments,)
    else:
        segments = tuple(segments)
    if not segments or shape not in ('circular', 'rectangular', 'petal'):
        raise ValueError('Choose a circular, rectangular or petal horn with at least one segment')
    if not isfinite(sound_speed_cm_s) or sound_speed_cm_s <= 0:
        raise ValueError('Construction sound speed must be positive and finite')
    if endpoint_angles_degrees is not None:
        endpoint_angles_degrees = tuple(endpoint_angles_degrees)
        if (len(segments) != 1 or segments[0].profile not in ('Rad', 'Tra')
                or len(endpoint_angles_degrees) != 2 or not all(map(isfinite, endpoint_angles_degrees))):
            raise ValueError('Prepared endpoint angles require one Rad or Tra segment and two finite angles')
    if exact_le_cleach:
        if len(segments) != 1 or segments[0].profile != 'Lec' or shape != 'circular' or increment_cm is not None:
            raise ValueError('Exact Le Cléac’h requires one circular Le Cléac’h segment and its native interval')
        segment = segments[0]
        return exact_le_cleach_profile(segment.throat_area_cm2, segment.cutoff_hz, segment.parameter,
                                       sound_speed_cm_s=sound_speed_cm_s)
    if any(before.mouth_area_cm2 != after.throat_area_cm2 for before, after in zip(segments, segments[1:])):
        raise ValueError('Horn profile export requires continuous segment junctions')
    tapers = ()
    if shape == 'rectangular':
        dimensions = tuple(end_widths_cm) if end_widths_cm is not None else ()
        tapers = (taper,)*len(segments) if isinstance(taper, str) else tuple(taper)
        if (len(dimensions) != len(segments)+1 or not all(isfinite(v) and v > 0 for v in dimensions)
                or len(tapers) != len(segments) or any(t not in ('Con', 'Exp', 'Uni') for t in tapers)):
            raise ValueError('Rectangular profile needs positive junction dimensions and Con, Exp or Uni per segment')
    if shape == 'petal':
        sides = (petals,)*len(segments) if isinstance(petals, int) else tuple(petals or ())
        if len(sides) != len(segments) or any(type(n) is not int or n < 3 for n in sides):
            raise ValueError('Each petal section requires at least three petals')
    else:
        sides = ()
    increments = ((increment_cm,)*len(segments) if increment_cm is None or isinstance(increment_cm, (int, float))
                  else tuple(increment_cm))
    if len(increments) != len(segments):
        raise ValueError('Use one export increment per segment')

    profiles = []
    for i, (segment, increment) in enumerate(zip(segments, increments)):
        area_in, area_out, length = segment.throat_area_cm2, segment.mouth_area_cm2, segment.length_cm
        profile = 'Con' if segment.profile == 'Cyl' else segment.profile
        if not isfinite(length) or length <= 0:
            raise ValueError('Construction profile length must be positive and finite')
        two_rows = increment == length
        step = (length/40 if increment is None else length/2 if two_rows else increment)
        points = _construction_rows(segment, profile, step, sound_speed_cm_s, endpoint_angles_degrees)
        rows = []
        for x, area, radius, angle in points:
            half_width = half_height = None
            if shape == 'rectangular':
                first, last = dimensions[i:i+2]
                relative = x/length
                if tapers[i] == 'Con':
                    dimension = first+(last-first)*relative
                elif tapers[i] == 'Exp':
                    dimension = first*(last/first)**relative
                else:
                    ratio_start, ratio_end = first**2/area_in, last**2/area_out
                    dimension = sqrt(area*(ratio_start+(ratio_end-ratio_start)*relative))
                half_width, half_height = dimension/2, area/dimension/2
                if height_flare:
                    half_width, half_height = half_height, half_width
            elif shape == 'petal':
                tangent = tan(pi/sides[i])
                half_width = sqrt(area*tangent/sides[i])
                half_height = half_width/tangent
            rows.append(HornProfileRow(x, area, radius, angle, half_width, half_height))
        if shape != 'circular':
            side = _develop_wall([(r.x_cm, r.half_width_cm if shape == 'rectangular' else r.half_height_cm)
                                  for r in rows])
            top = (_develop_wall([(r.x_cm, r.half_height_cm) for r in rows]) if shape == 'rectangular'
                   else (None,)*len(rows))
            rows = [replace(row, side_length_cm=a, top_length_cm=b) for row, a, b in zip(rows, side, top)]
        if two_rows:
            rows = rows[:3:2]
        profiles.append(tuple(rows))
    return HornSchematic(shape, tuple(profiles), height_flare, sides, tapers)


@dataclass(frozen=True)
class HornWireframe:
    vertices: tuple[tuple[float, float, float], ...]
    edges: tuple[tuple[int, int], ...]

    def projected_vertices(self, first_angle=90., second_angle=90.):
        """Apply the original frmView rotation, with the default reset angles."""
        angle1, angle2 = map(degrees_to_radians, (first_angle, second_angle))
        c1, s1, c2, s2 = cos(angle1), sin(angle1), cos(angle2), sin(angle2)
        return tuple((c2*x+s1*s2*y-c1*s2*z, c1*y+s1*z, s2*x-s1*c2*y+c1*c2*z)
                     for x, y, z in self.vertices)


def horn_wireframe(schematic):
    """The 0xff4820 mesh in its centered, normalized viewer coordinates."""
    if schematic.shape != 'circular' or len(schematic.profiles) != 1:
        raise ValueError('The wireframe requires one circular horn segment')
    profile = schematic.profiles[0]
    span = max(row.x_cm for row in profile)
    scale = 400/max(span, 2*max(row.radius_cm for row in profile))
    sections = tuple((scale*(span/2-row.x_cm), scale*row.radius_cm) for row in profile)
    azimuth = tuple((cos(i*(2*pi/30)), sin(i*(2*pi/30))) for i in range(31))
    vertices, edges = [], []

    def line(samples):
        start = len(vertices)
        vertices.extend(samples)
        edges.extend((i, i-1) for i in range(start+1, len(vertices)))

    for c, s in azimuth:
        line((r*c, y, r*s) for y, r in sections)
    for y, r in sections:
        line((r*c, y, r*s) for c, s in azimuth)
    return HornWireframe(tuple(vertices), tuple(edges))


def plot_horn_wireframe(wireframe, *, ax=None):
    """Draw the original mesh with an interactive 3D Matplotlib axes."""
    from matplotlib import pyplot
    from mpl_toolkits.mplot3d.art3d import Line3DCollection

    if ax is None:
        _, ax = pyplot.subplots(subplot_kw={'projection': '3d'})
    vertices = wireframe.projected_vertices()
    ax.add_collection3d(Line3DCollection([(vertices[a], vertices[b]) for a, b in wireframe.edges]))
    ax.auto_scale_xyz(*zip(*vertices))
    ax.set_box_aspect((1, 1, 1))
    ax.set_axis_off()
    return ax


def plot_horn_panel(panel, *, ax=None):
    """Draw a sectional or flat construction panel with physical dimensions."""
    from hornresp_charts import _axes

    ax = _axes(ax)
    offset = 0.
    for section in panel.sections:
        x, y = zip(*section)
        x = tuple(offset+v for v in x)
        wall, = ax.plot(x, y)
        ax.plot(x, tuple(-v for v in y), color=wall.get_color())
        offset = max(x)
    ax.axhline(0, color='0.6', linewidth=.7)
    ax.set(title=panel.label, xlabel=panel.horizontal_label, ylabel='Transverse position (cm)', aspect='equal')
    return ax


def plot_horn_schematic(schematic, *, ax=None):
    """Draw both halves of each axial profile on shared physical coordinates."""
    from hornresp_charts import _axes

    ax = _axes(ax)
    x_offset = 0.
    for i, profile in enumerate(schematic.profiles):
        x = tuple(x_offset+r.x_cm for r in profile)
        sizes = [(tuple(r.radius_cm for r in profile), 'Diameter')]
        if schematic.shape != 'circular':
            sizes = [(tuple(r.half_width_cm for r in profile), 'Width')]
            if schematic.shape == 'rectangular':
                sizes.append((tuple(r.half_height_cm for r in profile), 'Height'))
        for dimensions, label in sizes:
            line, = ax.plot(x, dimensions, label=label if i == 0 else None)
            ax.plot(x, tuple(-y for y in dimensions), color=line.get_color())
        x_offset = x[-1]
    ax.set(xlabel='Axial length (cm)', ylabel='Transverse position (cm)', aspect='equal')
    ax.legend()
    return ax
