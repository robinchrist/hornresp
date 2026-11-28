"""Current Record inputs and axial raster from frmWavefront."""

from functools import partial
from math import exp, floor, hypot, isfinite, log, pi, sqrt, tan

from hornresp_direct_radiators import DirectRadiator
from hornresp_profiles import le_cleach_profile, profile_radius
from hornresp_special_offset import SpecialOffset
from hornresp_special_offset_coupled import SpecialOffsetCoupled
from hornresp_topologies import NativeHornSegment
from hornresp_wavefront import WavefrontDesign, WavefrontSource


_TOPOLOGIES = frozenset(('normal', 'OD', 'OD1', 'OD2', 'OD3', 'TH', 'TH1',
                         'CH', 'CH1', 'CH2', 'CH3', 'SH1', 'SH2', 'SH3', 'SH4',
                         'PH1', 'PH2', 'PH3', 'PH4'))


def _segment_radii(profile, parameter, first, last, start, stop, count):
    if profile == 'Bes' and first != last:
        exponent = round(parameter)
        if exponent == 0:
            for j in range(start+1,stop+1):
                yield j, first
            return
        flare = ((last/first)**(2/exponent)-1)/count
        for j in range(start+1, stop+1):
            yield j, round(first*(1+j*flare)**(exponent/2))
        return
    if profile == 'Hyp' and parameter != 99999.99 and first != last:
        ratio = last/first
        rate = log((ratio+sqrt(ratio**2-1+parameter**2))/(1+parameter))/count
        for j in range(1, count+1):
            k = rate*j
            yield j, round(first*((1+parameter)*exp(k)+(1-parameter)*exp(-k))/2)
        return
    for j in range(start+1, stop+1):
        t = (j-start)/count
        if profile == 'Exp':
            current = first*(last/first)**t
        elif profile == 'Par':
            current = sqrt(first**2 + (last**2-first**2)*t)
        else:
            current = first+(last-first)*t
        yield j, round(current)


def _le_cleach_cells(segment, density, sound_speed):
    curve = le_cleach_profile(segment.throat_area_cm2,segment.mouth_area_cm2,
                              segment.cutoff_hz,segment.parameter,
                              mouth_tangent_angle=segment.mouth_tangent_angle,
                              sound_speed=sound_speed)
    points = curve['coordinates']
    end = curve['mouth_index']-1
    peak = curve['maximum_x_index']-1
    step = segment.length_cm/max(1.,density*segment.length_cm)
    position = overshoot = 0.
    stop = points[peak][0]
    column, cursor = 1, 1
    while True:
        if position > stop:
            overshoot = step-(position-stop)
            position = stop
        for cursor in range(cursor,end+1):
            x, radius = points[cursor]
            if x > position:
                x0, r0 = points[cursor-1]
                projected = r0+(radius-r0)*((position-x0)/(x-x0))
                yield column, max(1,round(projected*density))
                break
        if position == stop:
            break
        position += step
        column += 1
    if end <= peak:
        return
    offset = column
    position -= overshoot
    cursor = peak-1
    while True:
        position = max(position,points[end][0])
        for cursor in range(cursor,end+1):
            x, radius = points[cursor]
            if x < position:
                x0, r0 = points[cursor-1]
                projected = r0+(radius-r0)*((position-x0)/(x-x0))
                yield 2*offset-column, round(projected*density)
                break
        if position == points[end][0]:
            break
        column += 1
        position -= step


def _curved_segment_cells(segment, first, last, count, step_cm, sound_speed):
    profile, parameter = segment.profile, segment.parameter
    if profile == 'Obl':
        length = segment.length_cm
        t = tan(parameter*pi/180)
        a1, a2 = segment.throat_area_cm2, segment.mouth_area_cm2
        q = (a2-a1-2*sqrt(pi*a1)*length*t)/(pi*length**2)
        for j in range(1,count+1):
            yield j, round(sqrt(q*j*j+(first+2*j*t)*first))
    elif profile == 'Rad':
        radius = parameter/step_cm
        chord = hypot(count,last-first)
        rise = sqrt(radius**2-(chord/2)**2)
        x = count/2-rise*(last-first)/chord
        y = (first+last)/2+rise*count/chord
        for j in range(1,count+1):
            yield j, round(y-sqrt(radius**2-(j-x)**2))
    elif profile == 'Tra':
        def distance(radius, limit):
            root = sqrt(max(0,limit**2-radius**2))
            return root-limit*log((root+limit)/radius)
        exact_first = max(1.,sqrt(segment.throat_area_cm2/pi)/step_cm)
        exact_last = max(1.,sqrt(segment.mouth_area_cm2/pi)/step_cm)
        low, high = 0., sound_speed/(2*pi*exact_last)
        while True:
            cutoff = (low+high)/2
            limit = sound_speed/(2*pi*cutoff)
            start_x = distance(exact_first,limit)
            if distance(exact_last,limit)-start_x > count:
                low = cutoff
            else:
                high = cutoff
            if high-low < .01:
                break
        for j in range(1,count+1):
            low, high = first, limit
            while True:
                r = (low+high)/2
                if distance(r,limit)-start_x < j:
                    low = r
                else:
                    high = r
                if high-low < .01:
                    break
            yield j, floor(r)
    elif profile == 'Sph':
        low, high = .0001, sound_speed/(4*pi)*log((last/first)**2)/count
        while True:
            cutoff = (low+high)/2
            rate = 4*pi*cutoff/sound_speed
            sphere = 4*parameter/rate
            a = sphere-sqrt(sphere**2-first**2)
            b = sphere-sqrt(sphere**2-last**2)
            if a+log(b/a)/rate-b < count:
                high = cutoff
            else:
                low = cutoff
            if high-low < .01:
                break
        for j in range(1,count+1):
            radius = profile_radius('Sph',pi*first**2,pi*last**2,count,j,
                                    parameter=parameter,cutoff_hz=cutoff,sound_speed=sound_speed)
            yield j, round(radius)


def wavefront_from_horn(segments, *, resolution=135, driver_area_cm2=None,
                        closed_mouth=False, topology='normal', front_chamber=None,
                        rear_duct=None, front_duct=None, front_neck=None,
                        sound_speed_cm_s=34400.):
    """Raster the native Current Record axial view of a calculator horn."""
    from hornresp import ProfileHorn, _SampledHypex

    if topology not in _TOPOLOGIES:
        raise ValueError(f'Unknown Current Record topology {topology!r}')
    if resolution not in (81, 135):
        raise ValueError('Current Record uses 81 or 135 elements')
    if driver_area_cm2 is not None and (not isfinite(driver_area_cm2) or driver_area_cm2 <= 0):
        raise ValueError('Driver area must be positive and finite')
    if not isfinite(sound_speed_cm_s) or sound_speed_cm_s <= 0:
        raise ValueError('Wavefront sound speed must be positive and finite')

    record = segments
    baffle_area = None
    if isinstance(segments,DirectRadiator):
        baffle_area = segments.area_cm2 if segments.area_cm2 is not None else driver_area_cm2
        if baffle_area is None or segments.mode == 'infinite_baffle':
            raise ValueError('Current Record requires a finite baffle or horn area')
        depth = segments.front_depth_cm
        segments = (NativeHornSegment('Cyl',baffle_area,baffle_area,depth),) if depth else ()
        topology = 'normal'
    elif isinstance(segments,SpecialOffset):
        topology = 'OD' if segments.entry_index == 1 else 'OD1'
        closed_mouth = True
        segments = segments.segments
    elif isinstance(segments,SpecialOffsetCoupled):
        topology, segments = 'CH1', segments.segments
        closed_mouth = True
    elif isinstance(segments,_SampledHypex):
        segments = (segments.segment,)
    elif isinstance(segments,(NativeHornSegment,ProfileHorn)):
        segments = (segments,)
    elif hasattr(segments,'__iter__'):
        record = segments = tuple(segments)
    else:
        raise ValueError('Current Record requires entered axial sections or a finite baffle')

    if baffle_area is None and (not 1 <= len(segments) <= 4
            or any(not isinstance(s,(NativeHornSegment,ProfileHorn)) for s in segments)):
        raise ValueError('Current Record needs one to four native horn sections')
    prepared_mouth = None
    for section in segments:
        if isinstance(section,NativeHornSegment):
            continue
        if len(segments) != 1 or section.profile not in ('Bes','Exp','Hyp','Lec','Obl','Rad','Sph','Tra'):
            raise ValueError('Current Record requires one standalone sampled profile')
        throat,mouth,length = section.throat_area_cm2,section.mouth_area_cm2,section.length_cm
        if (not all(isfinite(v) for v in (throat,mouth,length)) or min(length,throat) <= 0
                or mouth < 0 or (mouth == 0 and section.profile not in ('Lec','Sph'))):
            raise ValueError('Invalid Current Record profile dimensions')
        if section.profile not in ('Exp','Tra') and (section.parameter is None or not isfinite(section.parameter)):
            raise ValueError('Current Record requires a finite profile parameter')
        if section.profile == 'Lec' and (section.cutoff_hz is None or not isfinite(section.cutoff_hz)
                                         or section.cutoff_hz <= 0):
            raise ValueError('Le Cléac’h requires a positive cutoff')
        if section.profile == 'Sph' and section.parameter <= 0:
            raise ValueError('Spherical wave profile requires a positive T')
        if section.profile == 'Sph' and not mouth:
            computed = profile_radius('Sph',throat,throat,length,length,parameter=section.parameter,
                                      cutoff_hz=section.cutoff_hz,sound_speed=sound_speed_cm_s)
            prepared_mouth = pi*computed**2

    entered_count = len(segments)
    if topology in ('CH', 'CH1'):
        if entered_count < (2 if topology == 'CH' else 3):
            raise ValueError('Current Record needs both assigned compound horn paths')
        segments = segments[:-1]
    elif topology.startswith('SH'):
        segments = segments[:3]
    for i,(left,right) in enumerate(zip(segments,segments[1:])):
        if left.mouth_area_cm2 != right.throat_area_cm2 and not (i == 1 and topology in ('CH2','CH3')):
            raise ValueError('Current Record cannot open stepped sections within a horn path')
    areas = [segments[0].throat_area_cm2 if segments else baffle_area,
             *(s.mouth_area_cm2 for s in segments)]
    if prepared_mouth is not None:
        areas[-1] = prepared_mouth
    radii = [sqrt(area/pi) for area in areas]
    length, radius = sum(s.length_cm for s in segments), max(radii)
    longitudinal_limit, radial_limit = (51,25) if resolution == 81 else (85,42)
    density = radial_limit/radius if 2*radius > length else longitudinal_limit/length
    design = WavefrontDesign(resolution, 1/density)

    center = resolution//2
    axial = [0.]
    for segment in segments:
        axial.append(axial[-1]+max(1., segment.length_cm*density))
    pixel_radii = [max(1., radius*density) for radius in radii]
    radii = [round(radius) for radius in pixel_radii]

    tapped = topology in ('TH', 'TH1')
    offset_index = {'OD':1, 'OD1':2, 'OD3':1, 'CH1':1}.get(topology, 0)
    if tapped:
        offset_index = 1
    if offset_index and offset_index >= len(segments):
        raise ValueError(f'{topology} requires a segment after its driver entry')
    front_area = front_chamber.area_cm2 if front_chamber and front_chamber.volume_cm3 else 0
    neck = front_neck or front_duct
    neck_area = front_neck.throat_area_cm2 if front_neck is not None else neck.area_cm2 if neck else 0
    shaped_chamber = topology == 'CH' and neck_area and neck.length_cm and front_area
    aperture = min(areas[0], areas[0] if shaped_chamber else
                   (front_area or driver_area_cm2 or areas[0]))
    cap_radius = 0 if offset_index else max(1, round(sqrt(aperture/pi)*density))

    def wall(x, first, last):
        if 0 <= x < resolution:
            for y in range(first,last+1):
                design.walls.update((x,row) for row in (center-y,center+y) if 0 <= row < resolution)

    wall(0, cap_radius, radii[0])
    last_column, last_radius = 0, 0
    previous_boundary = 0.
    for i, segment in enumerate(segments):
        start, stop = round(previous_boundary), round(axial[i+1])
        count = max(1, round(axial[i+1]-previous_boundary))
        first, last = radii[i:i+2]
        profile = segment.profile
        parameter = (segment.profile_parameter if isinstance(segment,NativeHornSegment) else segment.parameter)
        if profile == 'Lec':
            cells = _le_cleach_cells(segment,density,sound_speed_cm_s)
        elif profile in ('Sph','Tra') and last <= first:
            if last < first:
                raise ValueError(f'Current Record {profile} requires an expanding profile')
            cells = ((j,first) for j in range(1,count+1))
        elif profile in ('Obl','Rad','Sph','Tra'):
            cells = _curved_segment_cells(segment,first,last,count,design.element_size_cm,sound_speed_cm_s)
        else:
            cells = _segment_radii(profile,parameter,first,last,start,stop,count)
        expanding = profile in ('Hyp','Lec','Obl','Rad','Sph','Tra') and parameter != 99999.99
        previous = first
        for j, current in cells:
            if not expanding or previous <= current:
                wall(j-1,min(previous,current),max(previous,current))
                if profile != 'Lec' or j-1 > last_column:
                    last_radius = current
            if profile != 'Lec' or j-1 > last_column:
                last_column = j-1
            previous = current
        previous_boundary = axial[i+1] if expanding else stop
    if closed_mouth:
        wall(last_column,0,last_radius)

    def drive(index, side):
        # The original rounds full coordinates after adding the 20-cell halo.
        x = round(19+axial[index])-19
        radius = pixel_radii[index]-1 if index else cap_radius
        first_y = round(center+20-radius)-20
        last_y = round(center+20+radius)-20
        for y in range(max(0,first_y),min(resolution,last_y+1)):
            design.sources[x,y] = WavefrontSource(side=side)

    drive(offset_index, 1)
    if tapped:
        second = 2 if topology == 'TH1' or entered_count == 3 else 3
        if second >= len(segments):
            raise ValueError(f'{topology} requires a segment after its second driver entry')
        drive(second, -1)
    design._record_layout = partial(wavefront_from_horn,record,topology=topology,
                                    driver_area_cm2=driver_area_cm2,closed_mouth=closed_mouth,
                                    front_chamber=front_chamber,front_duct=front_duct,
                                    rear_duct=rear_duct,front_neck=front_neck,
                                    sound_speed_cm_s=sound_speed_cm_s)
    return design
