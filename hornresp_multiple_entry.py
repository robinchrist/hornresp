"""Multiple Entry Horn Wizard acoustic coupling, in Hornresp's native units."""
from cmath import rect
from dataclasses import dataclass, replace
from decimal import Decimal, ROUND_HALF_UP
from math import degrees, isfinite, log10, pi, sqrt
from typing import TYPE_CHECKING

from hornresp_drivers import mechanical_impedance
from hornresp_driver_conversion import _canonical_decimal
from hornresp_filter_settings import ActiveFilter, Crossover, EqualizerBand
from hornresp_filters import biquad_coefficients, biquad_response
from hornresp_losses import propagation_values
from hornresp_math import complex_phase
from hornresp_phase import frequency_grid, phase_outputs
from hornresp_segments import conical_transfer, exponential_transfer, parabolic_transfer, propagate_pair
from hornresp_topologies import NativeHornSegment, _matrix_product, horn_load, segment_transfer

if TYPE_CHECKING:
    from hornresp import DriverParameters, RearAirLoad, RearChamber


_ENTRY_PLACEMENTS = {
    'Entry S2': (0,1),
    'Entry S3': (0,2),
    'Entry S4': (0,3),
    'Entries S2 & S3': (0,1,2),
    'Entries S2 & S4': (0,1,3),
    'Entries S3 & S4': (0,2,3),
}
_EQ_KINDS = {'peaking': -11, 'low_shelf': -12, 'high_shelf': -13,
             'low_pass': -14, 'high_pass': -15}


def _format_decimal(value, places):
    number = _canonical_decimal(abs(value)) if value else Decimal(0)
    rounded = float(number.quantize(Decimal(1).scaleb(-places), rounding=ROUND_HALF_UP))
    return -rounded if rounded and value < 0 else rounded


@dataclass(frozen=True)
class EntryNetworkResponse:
    driver_flows: tuple[complex, ...]  # cm³/s at each diaphragm
    entry_pressures: tuple[complex, ...]  # dyn/cm² in the main horn
    downstream_flow: complex  # cm³/s just downstream of the final injection


def solve_entry_network(source_pressures, source_impedances, between_entries, side_ducts, downstream_impedance):
    """Solve the simultaneous two- or three-entry network at one frequency.

    Each source presents Pdriver = Psource − Zsource * Qdriver. Matrices are
    the original forward row-vector matrices, between successive entries and
    from each offset diaphragm to its entry. The downstream termination can
    include the remaining horn sections and radiation load.
    """
    pressures, impedances = tuple(source_pressures), tuple(source_impedances)
    between_entries, side_ducts = tuple(between_entries), tuple(side_ducts)
    count = len(pressures)
    if count not in (2, 3) or len(impedances) != count or len(between_entries) != count-1 or len(side_ducts) != count-1:
        raise ValueError('Supply two or three drivers and one main and side path for each offset entry')
    for state in (*pressures, *impedances, downstream_impedance):
        if not isfinite(state.real) or not isfinite(state.imag):
            raise ValueError('Prepared source pressures and impedances must be finite')
    # Start at the last junction, impose pressure continuity, remove the injected
    # duct flow, then traverse the preceding horn backwards.
    def upstream(flow, excitations):
        pressure = downstream_impedance * flow
        driver_flows, junctions = [], []
        for i in range(count-1, 0, -1):
            junctions.append(pressure)
            (a, b), (c, d) = side_ducts[i-1]
            q = (d*excitations[i] - pressure)/(d*impedances[i] - b)
            driver_flows.append(q)
            flow -= a*q + c*(excitations[i] - impedances[i]*q)
            (a, b), (c, d) = between_entries[i-1]
            det = a*d-b*c
            flow, pressure = (d*flow-c*pressure)/det, (a*pressure-b*flow)/det
        residual = pressure + impedances[0]*flow - excitations[0]
        return residual, (flow, *reversed(driver_flows)), (pressure, *reversed(junctions))

    try:
        offset = upstream(0j, pressures)[0]
        slope = upstream(1+0j, (0j,)*count)[0]
        downstream_flow = -offset/slope
        _, flows, nodes = upstream(downstream_flow, pressures)
    except ZeroDivisionError as exc:
        raise ValueError('The multiple-entry acoustic network is singular') from exc
    return EntryNetworkResponse(flows, nodes, downstream_flow)


@dataclass(frozen=True)
class MultipleEntryFilter:
    """One way's Butterworth/Linkwitz–Riley crossover and four editable EQ bands."""

    crossover: Crossover = Crossover(1, highpass_parameter=1, lowpass_parameter=1)
    crossover_enabled: bool = False
    bands: tuple[EqualizerBand, ...] = (EqualizerBand(-11, 0, .01),)*4
    bands_enabled: tuple[bool, ...] = (False,)*4
    slope_units: tuple[str, str] = ('octave', 'octave')

    def __post_init__(self):
        if not isinstance(self.crossover, Crossover) or self.crossover.mode not in (1, 2):
            raise ValueError('Select Butterworth or Linkwitz–Riley')
        start = 1 if self.crossover.mode == 1 else 2
        if any(n not in range(start, 9, start) for n in
               (self.crossover.highpass_parameter, self.crossover.lowpass_parameter)):
            raise ValueError('Enter a supported crossover order')
        bands, enabled, units = tuple(self.bands), tuple(self.bands_enabled), tuple(self.slope_units)
        if len(bands) != 4 or len(enabled) != 4 or len(units) != 2:
            raise ValueError('Four EQ bands and two slope units are required')
        if not all(type(v) is bool for v in (*enabled, self.crossover_enabled)):
            raise ValueError('Filter switches require boolean values')
        if any(unit not in ('octave', 'decade') for unit in units):
            raise ValueError('Select dB per octave or decade')
        for band in bands:
            if not isinstance(band, EqualizerBand) or band.kind not in _EQ_KINDS.values():
                raise ValueError('Select a Multiple Entry EQ band kind')
            if not all(map(isfinite, (band.frequency_hz, band.q, band.gain_db))) or band.frequency_hz < 0 or band.q <= 0:
                raise ValueError('Enter a nonnegative frequency, positive Q and finite gain')
        object.__setattr__(self, 'bands', bands)
        object.__setattr__(self, 'bands_enabled', enabled)
        object.__setattr__(self, 'slope_units', units)

    def response(self, frequency_hz):
        if not isfinite(frequency_hz) or frequency_hz <= 0:
            raise ValueError('Filter frequency must be positive and finite')
        gain, phase = self.crossover.response(frequency_hz) if self.crossover_enabled else (1, 0)
        eq = 1+0j
        for band, enabled in zip(self.bands, self.bands_enabled):
            if enabled and band.frequency_hz:
                coefficients = biquad_coefficients(band.kind, band.frequency_hz, band.q, band.gain_db)
                eq *= biquad_response(frequency_hz, *coefficients)
        return gain*abs(eq), phase+complex_phase(eq)

    def toggle_alignment(self):
        crossover = self.crossover
        mode = 3-crossover.mode
        def order(n):
            return n if mode == 1 else 2*((int(n)+1)//2)
        return replace(self, crossover=replace(crossover, mode=mode,
            highpass_parameter=order(crossover.highpass_parameter),
            lowpass_parameter=order(crossover.lowpass_parameter)))

    def toggle_slope_unit(self, side):
        if side not in ('highpass', 'lowpass'):
            raise ValueError('Select a high-pass or low-pass slope')
        units = list(self.slope_units)
        i = int(side == 'lowpass')
        units[i] = 'decade' if units[i] == 'octave' else 'octave'
        return replace(self, slope_units=tuple(units))

    def slope_db(self, side):
        if side not in ('highpass', 'lowpass'):
            raise ValueError('Select a high-pass or low-pass slope')
        unit = self.slope_units[side == 'lowpass']
        return -getattr(self.crossover, side+'_parameter')*(6 if unit == 'octave' else 20)

    def with_band_pass(self, *, enabled=None, **cutoffs_and_orders):
        crossover = replace(self.crossover, **cutoffs_and_orders)
        return replace(self, crossover=crossover,
                       crossover_enabled=self.crossover_enabled if enabled is None else enabled)

    def with_equalizer(self, slot, *, kind=None, frequency_hz=None, q=None, gain_db=None, enabled=None):
        if type(slot) is not int or not 1 <= slot <= 4:
            raise ValueError('Select EQ band 1 through 4')
        bands, switches = list(self.bands), list(self.bands_enabled)
        changes = {name: value for name, value in (('frequency_hz', frequency_hz), ('q', q), ('gain_db', gain_db))
                   if value is not None}
        if kind is not None:
            if kind not in _EQ_KINDS:
                raise ValueError('Select peaking, low_shelf, high_shelf, low_pass or high_pass')
            changes['kind'] = _EQ_KINDS[kind]
        if changes.get('kind', bands[slot-1].kind) in (-14, -15):
            changes['gain_db'] = 0.
        bands[slot-1] = replace(bands[slot-1], **changes)
        if enabled is not None:
            switches[slot-1] = enabled
        return replace(self, bands=tuple(bands), bands_enabled=tuple(switches))


@dataclass(frozen=True)
class EntryDriver:
    """One prepared Nd, ME1 or ME2 assembly, with its native Eg setting."""

    driver: 'DriverParameters'
    voltage: float = 2.83
    source_resistance: float = 0
    delay_cm: float = 0
    polarity: int = 1
    rear_chamber: 'RearChamber | RearAirLoad | None' = None
    duct: tuple[NativeHornSegment, ...] = ()
    active_filter: ActiveFilter | MultipleEntryFilter | None = None
    airflow_resistivity_mks: float = 0.
    delay_unit: str = 'cm'

    def __post_init__(self):
        from hornresp import DriverParameters, RearChamber, RearAirLoad
        if not isinstance(self.driver, DriverParameters):
            raise ValueError('Each entry requires an effective DriverParameters assembly')
        if self.driver.loss_compliance or self.driver.lossy_coil or self.driver.lossy_inductance:
            raise ValueError('The recovered Multiple Entry solver uses Re, Le and a real compliance')
        if not all(isfinite(x) and x >= 0 for x in (self.voltage, self.source_resistance)):
            raise ValueError('Amplifier voltage and source resistance must be finite and nonnegative')
        if self.polarity not in (-1, 1) or not isfinite(self.delay_cm):
            raise ValueError('Select positive or negative polarity and a finite delay distance')
        if self.delay_unit not in ('cm', 'ms'):
            raise ValueError('Select centimetres or milliseconds for delay')
        if self.rear_chamber is not None and not isinstance(self.rear_chamber, (RearChamber, RearAirLoad)):
            raise ValueError('Use a prepared rear chamber or rear air load')
        if self.active_filter is not None and not isinstance(self.active_filter, (ActiveFilter, MultipleEntryFilter)):
            raise ValueError('Use a prepared filter for the band crossover and EQ')
        object.__setattr__(self, 'duct', tuple(self.duct))
        if any(not isinstance(s, NativeHornSegment) for s in self.duct):
            raise ValueError('Supply prepared acoustic sections from the diaphragm to its entry')
        if not isfinite(self.airflow_resistivity_mks) or self.airflow_resistivity_mks < 0:
            raise ValueError('Duct airflow resistivity must be nonnegative and finite')
        if self.airflow_resistivity_mks and (not self.duct or self.duct[-1].profile not in ('Cyl','Con','Exp','Par')):
            raise ValueError('Filling requires a tapered or cylindrical offset duct')


@dataclass(frozen=True)
class MultipleEntryPoint:
    frequency_hz: float
    network: EntryNetworkResponse
    mouth_volume_velocity_cm3_s: complex
    mouth_power_w: float
    spl_db: float
    phase_degrees: float
    electrical_impedances: tuple[complex | None, ...]
    peak_displacements_mm: tuple[float, ...]


@dataclass(frozen=True)
class MultipleEntryChart:
    """A chart with the native column labels, including the phase column for FRD/ZMA."""
    frequencies_hz: tuple[float, ...]
    values: tuple[float, ...]
    quantity: str
    phase_degrees: tuple[float, ...] | None

    def export(self, filetype='txt', *, decimal='.'):
        """Return the original two- or three-column layout as CRLF text."""
        if decimal not in ('.', ','):
            raise ValueError('Select a point or comma decimal separator')
        extension = {'SPL (dB)': 'frd', 'Ze (ohms)': 'zma', 'Xd (mm)': 'csv'}[self.quantity]
        if filetype not in ('txt', extension):
            raise ValueError(f'This chart supports txt and {extension}')
        csv = filetype == 'csv'
        separator = (';' if decimal == ',' else ',') if csv else '\t'
        headers = ['Freq (hertz)', self.quantity]
        if self.phase_degrees is not None:
            headers.append('WPhase (deg)' if extension == 'frd' else 'ZePhase (deg)')
        lines = [separator.join(headers)]
        def field(value, digits):
            # frmMultipleEntry applies 0.000000, then 0.00 / 0.000, then @@@@@@@@! for text.
            n = _canonical_decimal(abs(value)) if value else Decimal(0)
            n = n.quantize(Decimal('.000001'), rounding=ROUND_HALF_UP)
            n = n.quantize(Decimal(1).scaleb(-digits), rounding=ROUND_HALF_UP)
            written = format(-n if n and value < 0 else n, 'f')
            return written.replace('.', decimal) if csv else written[-8:].ljust(8)
        for i, frequency in enumerate(self.frequencies_hz):
            row = [field(frequency, 2), field(self.values[i], 3 if extension == 'csv' else 2)]
            if self.phase_degrees is not None:
                row.append(field(self.phase_degrees[i], 2))
            lines.append(separator.join(row))
        return '\r\n'.join(lines)+'\r\n'


@dataclass(frozen=True)
class MultipleEntryWizard:
    """Prepared finite multiple-entry horn, ordered from the throat to the mouth.

    Entry indices count main-horn sections before each driver, starting at zero.
    Omit them to place the offset drivers at S2 and (for three ways) S3.
    """

    segments: tuple[NativeHornSegment, ...]
    entries: tuple[EntryDriver, ...]
    entry_indices: tuple[int, ...] | None = None
    space_factor: float = 2
    sound_speed_cm_s: float = 34400
    density_g_cm3: float = .001205
    auto_junctions: tuple[int, ...] = ()
    drive_mode: str = 'voltage'

    @classmethod
    def from_records(cls, nd, me1, me2=None, *, placement=None, lumped=False,
                     auto_junctions=()):
        """Open the wizard from a saved Nd record and explicit ME1/ME2 companions."""
        from hornresp_record_calculator import _multiple_entry_arguments

        wizard = cls(**_multiple_entry_arguments(nd, me1, me2, lumped, auto_junctions))
        return wizard if placement is None else wizard.with_entry_placement(placement)

    def __post_init__(self):
        segments, entries = tuple(self.segments), tuple(self.entries)
        indices = tuple(range(len(entries))) if self.entry_indices is None else tuple(self.entry_indices)
        if len(segments) == 2 and len(entries) == 3:
            entries = entries[:2]  # ME2 is inactive on a two-section Nd record.
            if len(indices) == 3:
                indices = indices[:2]
        if not 2 <= len(entries) <= len(segments) <= 4 or len(entries) > 3:
            raise ValueError('Two or three drivers require at least as many sections, up to four')
        if any(not isinstance(s, NativeHornSegment) or s.profile not in ('Cyl', 'Con', 'Exp', 'Par') for s in segments):
            raise ValueError('Select Con, Exp, Par or cylindrical horn segments')
        if any(a.mouth_area_cm2 != b.throat_area_cm2 for a, b in zip(segments, segments[1:])):
            raise ValueError('The Multiple Entry Horn Wizard requires continuous junction areas')
        if any(not isinstance(e, EntryDriver) for e in entries):
            raise ValueError('Provide one EntryDriver for each active entry')
        if (len(indices) != len(entries) or any(type(i) is not int for i in indices) or indices[0] != 0
                or any(a >= b for a, b in zip(indices, indices[1:])) or indices[-1] >= len(segments)):
            raise ValueError('Place the first driver at the throat and each offset at a later internal junction')
        if entries[0].delay_cm != 0:
            raise ValueError('The throat driver is the delay reference')
        if entries[0].airflow_resistivity_mks:
            raise ValueError('The native filling control applies to offset entries')
        if self.drive_mode not in ('voltage','velocity','acceleration'):
            raise ValueError('Select voltage, velocity or acceleration for the throat drive')
        if not all(isfinite(x) and x > 0 for x in (self.space_factor, self.sound_speed_cm_s, self.density_g_cm3)):
            raise ValueError('Air constants and radiation space must be positive and finite')
        automatic = tuple(sorted(self.auto_junctions))
        if (any(type(i) is not int or not 0 < i < len(segments) for i in automatic)
                or len(set(automatic)) != len(automatic)):
            raise ValueError('Automatic junctions must be distinct interior section boundaries')
        if automatic:
            # A continuous run of Auto sliders inherits its first segment's flare.
            from hornresp_loudspeaker_wizard import _wizard_junction_area
            sections = list(segments)
            fixed = [i for i in range(len(segments)+1) if i not in automatic]
            for start, end in zip(fixed, fixed[1:]):
                if end == start+1:
                    continue
                profile = sections[start].profile
                if profile == 'Cyl':
                    profile = 'Con'
                lengths = [s.length_cm for s in sections[start:end]]
                first, last = sections[start].throat_area_cm2, sections[end-1].mouth_area_cm2
                areas = [first] + [_wizard_junction_area(first, last, sum(lengths[:i]), sum(lengths[i:]), profile)
                                   for i in range(1, len(lengths))] + [last]
                for i in range(end-start):
                    sections[start+i] = replace(sections[start+i], profile=profile, throat_area_cm2=areas[i],
                                                mouth_area_cm2=areas[i+1])
            segments = tuple(sections)
        object.__setattr__(self, 'auto_junctions', automatic)
        object.__setattr__(self, 'segments', segments)
        object.__setattr__(self, 'entries', entries)
        object.__setattr__(self, 'entry_indices', indices)

    @property
    def available_entry_placements(self):
        """Native junction choices for the current section and active driver counts."""
        return tuple(name for name,indices in _ENTRY_PLACEMENTS.items()
                     if len(indices) == len(self.entries) and indices[-1] < len(self.segments))

    @property
    def entry_placement(self):
        return next(name for name in self.available_entry_placements
                    if _ENTRY_PLACEMENTS[name] == self.entry_indices)

    @property
    def native_entry_selector(self):
        """The original propagation selector prepared by the entry menu."""
        sections = len(self.segments)
        if sections == 2:
            return 0
        if len(self.entries) == 2:
            return self.entry_indices[-1]+(3 if sections == 4 else 0)
        if sections == 3:
            return 3
        return 7+self.available_entry_placements.index(self.entry_placement)

    def with_entry_placement(self, selection):
        if selection not in self.available_entry_placements:
            raise ValueError('Select an entry placement available for this record')
        return replace(self,entry_indices=_ENTRY_PLACEMENTS[selection])

    def with_entry(self, index, **changes):
        """Update one assembly's polarity, delay, filter, chamber or duct settings."""
        if type(index) is not int or not 0 <= index < len(self.entries):
            raise ValueError('Select an active driver')
        entries = list(self.entries)
        entries[index] = replace(entries[index],**changes)
        return replace(self,entries=tuple(entries))

    def _offset_entry(self, index):
        if type(index) is not int or not 0 < index < len(self.entries):
            raise ValueError('Select an active offset driver')
        return self.entries[index]

    def delay_value(self, index):
        """Read the delay in the current unit, with the editor's two decimals."""
        entry = self._offset_entry(index)
        value = entry.delay_cm
        if entry.delay_unit == 'ms':
            value = 1000*value/self.sound_speed_cm_s
        return _format_decimal(value, 2)

    def with_delay(self, index, value):
        """Enter an offset delay in the current distance or time unit."""
        entry = self._offset_entry(index)
        if not isfinite(value):
            raise ValueError('Enter a finite delay')
        if entry.delay_unit == 'ms':
            value = _format_decimal(max(-2.91, min(2.91, value)), 2)*self.sound_speed_cm_s/1000
        return self.with_entry(index, delay_cm=_format_decimal(max(-200, min(200, value)), 2))

    def toggle_delay_unit(self, index):
        entry = self._offset_entry(index)
        return self.with_entry(index, delay_unit='ms' if entry.delay_unit == 'cm' else 'cm',
                               delay_cm=min(200, entry.delay_cm) if entry.delay_unit == 'ms' else entry.delay_cm)

    def with_automatic_delay(self, index):
        """Set the offset delay from prepared physical paths, in centimetres."""
        entry = self._offset_entry(index)
        main_length = sum(s.length_cm for s in self.segments[:self.entry_indices[index]])
        throat_length = sum(s.length_cm for s in self.entries[0].duct)
        offset_length = sum(s.length_cm for s in entry.duct)
        delay = _format_decimal(max(0, min(200, main_length+throat_length-offset_length)), 2)
        return self.with_entry(index, delay_cm=delay, delay_unit='cm')

    def reset_filters(self):
        """Apply F5 to every way's filter controls without changing the acoustic design."""
        def enabled(settings):
            if isinstance(settings, MultipleEntryFilter):
                return settings.crossover_enabled
            return bool(settings and settings.crossover and settings.enabled)
        return replace(self, entries=tuple(replace(entry,
            active_filter=MultipleEntryFilter(crossover_enabled=enabled(entry.active_filter))) for entry in self.entries))

    def calculate(self, frequency_hz, *, driven_entry=None):
        """Return the coupled terminal and mouth responses. A solo drive retains all loads."""
        if not isfinite(frequency_hz) or frequency_hz <= 0:
            raise ValueError('Frequency must be positive and finite')
        if driven_entry is not None and (type(driven_entry) is not int or not 0 <= driven_entry < len(self.entries)):
            raise ValueError('Select an active driver index or all drivers')
        omega = 2*pi*frequency_hz
        k, rho_c = omega/self.sound_speed_cm_s, self.density_g_cm3*self.sound_speed_cm_s
        indices = self.entry_indices
        tail = horn_load(self.segments[indices[-1]:], frequency_hz, self.space_factor,
                         self.sound_speed_cm_s, self.density_g_cm3)

        def path(sections):
            result = ((1, 0j), (0j, 1))
            for section in sections:
                result = _matrix_product(result, segment_transfer(section, k, rho_c))
            return result

        main = [path(self.segments[a:b]) for a, b in zip(indices, indices[1:])]
        ducts = []
        for entry in self.entries:
            if not entry.airflow_resistivity_mks:
                ducts.append(path(entry.duct))
                continue
            material_wave, material_impedance = propagation_values(
                frequency_hz,self.sound_speed_cm_s,self.density_g_cm3,1000*self.density_g_cm3,
                entry.airflow_resistivity_mks,True)
            section = entry.duct[-1]
            transfer = {'Con':conical_transfer,'Cyl':conical_transfer,
                        'Exp':exponential_transfer,'Par':parabolic_transfer}[section.profile]
            filled = transfer(section.throat_area_cm2,section.mouth_area_cm2,section.length_cm,
                              material_wave,material_impedance)
            ducts.append(_matrix_product(path(entry.duct[:-1]),filled))
        main[0] = _matrix_product(ducts[0], main[0])
        sources, impedances, amplifiers = [], [], []
        for i, entry in enumerate(self.entries):
            d = entry.driver
            area = d.area_cm2*1e-4
            coil = complex(d.resistance+entry.source_resistance, omega*d.inductance_mh/1000)
            mechanical = mechanical_impedance(frequency_hz, d.moving_mass_g, d.compliance, d.mechanical_resistance)
            rear = (entry.rear_chamber.impedance(frequency_hz, self.space_factor, self.sound_speed_cm_s,
                                                self.density_g_cm3, driver_area_cm2=d.area_cm2) if entry.rear_chamber else 0j)
            gain, phase = entry.active_filter.response(frequency_hz) if entry.active_filter else (1, 0)
            voltage = entry.voltage*entry.polarity*rect(gain, phase-k*entry.delay_cm)
            if driven_entry is not None and i != driven_entry:
                voltage = 0j
            forced = i == 0 and self.drive_mode != 'voltage'
            if forced:
                velocity = entry.voltage if driven_entry in (None,0) else 0.
                if self.drive_mode == 'acceleration':
                    velocity /= omega
                # The original finite SI pressure/flow source is 10^11.
                sources.append(1e12*area*velocity)
                impedances.append(rear + 1e6)
            else:
                sources.append(10*d.force_factor*voltage/(coil*area))
                impedances.append(rear + (mechanical + d.force_factor**2/coil)*1e-5/area**2)
            amplifiers.append((voltage,coil,mechanical,rear,forced))
        network = solve_entry_network(sources, impedances, main, ducts[1:], tail.throat_impedance)
        terminal, excursions = [], []
        for entry, (v, coil, mechanical, rear, forced), q in zip(self.entries,amplifiers,network.driver_flows):
            d = entry.driver
            velocity = q*.01/d.area_cm2
            if forced:
                pressure_pa = (network.entry_pressures[0]+rear*q)*.1
                force = mechanical*velocity + (d.area_cm2*1e-4)*pressure_pa
                current = force/d.force_factor
                v = coil*current+d.force_factor*velocity
            else:
                current = (v-d.force_factor*velocity)/coil
            terminal.append(v/current-entry.source_resistance if current else None)
            excursions.append(sqrt(2)*1000*abs(velocity)/omega)
        mouth = network.downstream_flow*tail.volume_velocity_ratios[-1]
        power = abs(mouth)**2 * tail.mouth_radiation_impedance.real * 1e-7
        pressure = sqrt(10*rho_c*power/(pi*self.space_factor))
        level = 20*log10(pressure/.00002) if pressure else -990.
        phase_flow = mouth
        if indices[-1] != len(self.entries)-1:
            # 0xad6ac0 / 0xb0a030 use fixed section two / three onward for phase.
            last_entry_flow = network.downstream_flow
            phase_flow, _ = propagate_pair(path(self.segments[len(self.entries)-1:]),
                                            last_entry_flow, last_entry_flow*tail.throat_impedance)
        return MultipleEntryPoint(frequency_hz, network, mouth, power, level if level >= -200 else -990.,
                                  phase_outputs(phase_flow)[0], tuple(terminal), tuple(excursions))

    def sweep(self, frequencies_hz=None, *, driven_entry=None, frequency_scale=10):
        """Calculate the 10–20000 or 1–2000 Hz chart, or an explicit frequency list."""
        if frequencies_hz is None:
            if frequency_scale not in (1, 10):
                raise ValueError('The chart starts at 1 or 10 Hz')
            frequencies_hz = frequency_grid(frequency_scale)[11:-1]
        return tuple(self.calculate(f, driven_entry=driven_entry) for f in frequencies_hz)

    def chart(self, kind='power', *, entry=None, frequencies_hz=None, frequency_scale=10):
        """Select total or individual power, or an individual impedance/displacement chart."""
        if kind not in ('power', 'impedance', 'displacement'):
            raise ValueError('Select power, impedance or displacement')
        if entry is None and kind != 'power':
            raise ValueError('Select a driver for impedance or displacement')
        if entry is not None and (type(entry) is not int or not 0 <= entry < len(self.entries)):
            raise ValueError('Select an active driver')
        points = self.sweep(frequencies_hz, driven_entry=entry if kind == 'power' else None,
                            frequency_scale=frequency_scale)
        frequencies = tuple(p.frequency_hz for p in points)
        if kind == 'power':
            return MultipleEntryChart(frequencies, tuple(p.spl_db for p in points), 'SPL (dB)',
                                      tuple(p.phase_degrees for p in points))
        if kind == 'displacement':
            return MultipleEntryChart(frequencies, tuple(p.peak_displacements_mm[entry] for p in points),
                                      'Xd (mm)', None)
        impedances = tuple(p.electrical_impedances[entry] for p in points)
        if None in impedances:
            raise ValueError('Terminal impedance is undefined at zero current')
        return MultipleEntryChart(frequencies, tuple(abs(z) for z in impedances), 'Ze (ohms)',
                                  tuple(degrees(complex_phase(z)) for z in impedances))

    def with_amplifier(self, entry, *, voltage=None, source_resistance=None, linked=False):
        """Apply an Eg or Rg adjustment. A linked edit updates every active amplifier."""
        if type(entry) is not int or not 0 <= entry < len(self.entries):
            raise ValueError('Select an active driver')
        changes = {}
        if voltage is not None:
            changes['voltage'] = voltage
        if source_resistance is not None:
            changes['source_resistance'] = source_resistance
        return replace(self, entries=tuple(replace(e, **changes) if linked or i == entry else e
                                           for i, e in enumerate(self.entries)))

    def with_auto_junction(self, junction, enabled=True):
        """Switch S2, S3 or S4 (indices 1–3) between automatic and manual area."""
        if type(junction) is not int or not 0 < junction < len(self.segments):
            raise ValueError('Select an internal junction')
        automatic = set(self.auto_junctions)
        if enabled:
            automatic.add(junction)
        else:
            automatic.discard(junction)
        return replace(self, auto_junctions=tuple(automatic))

    def with_area(self, junction, area_cm2):
        """Edit a manual inlet, outlet or internal junction on both adjoining sections."""
        if type(junction) is not int or not 0 <= junction <= len(self.segments) or junction in self.auto_junctions:
            raise ValueError('Select a manual junction, throat or mouth')
        sections = list(self.segments)
        for index, field in ((junction-1, 'mouth_area_cm2'), (junction, 'throat_area_cm2')):
            if 0 <= index < len(sections):
                s = sections[index]
                sections[index] = replace(s, profile='Con' if s.profile == 'Cyl' else s.profile,
                                          **{field: area_cm2})
        return replace(self, segments=tuple(sections))

    def with_length(self, section, length_cm):
        if type(section) is not int or not 0 <= section < len(self.segments):
            raise ValueError('Select an active section')
        sections = list(self.segments)
        sections[section] = replace(sections[section], length_cm=length_cm)
        return replace(self, segments=tuple(sections))

    def with_flare(self, section, profile):
        if type(section) is not int or not 0 <= section < len(self.segments):
            raise ValueError('Select an active section')
        while section in self.auto_junctions:
            section -= 1
        sections = list(self.segments)
        sections[section] = replace(sections[section], profile=profile)
        return replace(self, segments=tuple(sections))


@dataclass(frozen=True)
class MultipleEntryRecords:
    """Activated offset assemblies for opening the wizard on a prepared Nd record."""

    me1: EntryDriver | None = None
    me2: EntryDriver | None = None

    def __post_init__(self):
        if any(entry is not None and not isinstance(entry,EntryDriver) for entry in (self.me1,self.me2)):
            raise ValueError('Activate prepared ME1 and ME2 driver assemblies')

    def activate(self, role, entry):
        if role not in ('ME1','ME2') or not isinstance(entry,EntryDriver):
            raise ValueError('Activate an EntryDriver as ME1 or ME2')
        return replace(self,**{role.lower():entry})

    def deactivate(self, role):
        if role not in ('ME1','ME2'):
            raise ValueError('Select the ME1 or ME2 record')
        return replace(self,**{role.lower():None})

    def open(self, segments, nd, *, editable=True, placement=None, **options):
        """Open an editable forward Nd model using the currently activated records."""
        segments = tuple(segments)
        if not editable or not isinstance(nd,EntryDriver) or len(segments) < 2 or self.me1 is None:
            raise ValueError('Open an editable Nd record with at least two sections and active ME1')
        entries = (nd,self.me1,self.me2) if self.me2 is not None and len(segments) > 2 else (nd,self.me1)
        wizard = MultipleEntryWizard(segments,entries,**options)
        return wizard if placement is None else wizard.with_entry_placement(placement)


class MultipleEntryMemory:
    """The wizard's current design, baseline, four memories and power comparison."""
    def __init__(self, design: MultipleEntryWizard, *, frequency_scale=10):
        if not isinstance(design, MultipleEntryWizard):
            raise ValueError('Open a MultipleEntryWizard')
        if frequency_scale not in (1, 10):
            raise ValueError('Select a 1 or 10 Hz sweep')
        self._design = self.baseline = design
        self.previous = None
        self._slots = {}
        self.captured = None
        self.show_capture = False
        self.frequency_scale = frequency_scale
        self.upper_frequency_window = False
        self.spl_step_db = 5
        self.marker_frequency_hz = None

    @property
    def design(self):
        return self._design

    @design.setter
    def design(self, design):
        if not isinstance(design, MultipleEntryWizard):
            raise ValueError('Use an edited MultipleEntryWizard')
        if design != self._design:
            self.previous, self._design = self._design, design

    def store(self, slot):
        if type(slot) is not int or not 1 <= slot <= 4:
            raise ValueError('Select memory 1 through 4')
        self._slots[slot] = self.design

    def recall(self, slot):
        if type(slot) is not int or slot not in self._slots:
            raise ValueError('Select a stored memory from 1 through 4')
        self.design = self._slots[slot]
        return self.design

    def save_baseline(self):
        self.baseline = self.design

    def restore_baseline(self):
        self.design = self.baseline
        return self.design

    def reset_filters(self):
        self.design = self.design.reset_filters()
        self.marker_frequency_hz = None
        return self.design

    def toggle_frequency_range(self):
        self.upper_frequency_window = not self.upper_frequency_window
        return self.frequency_bounds_hz

    @property
    def frequency_bounds_hz(self):
        start = self.frequency_scale * (10 if self.upper_frequency_window else 1)
        return start, 200*start

    def _display_frequencies(self, frequencies):
        if frequencies is not None:
            return frequencies
        grid = frequency_grid(self.frequency_scale)
        start = 11 + (161 if self.upper_frequency_window else 0)
        return grid[start:start+371]

    def cycle_spl_scale(self):
        self.spl_step_db = {5: 6, 6: 3, 3: 5}[self.spl_step_db]
        return self.spl_step_db

    def chart(self, kind='power', *, entry=None, frequencies_hz=None):
        return self.design.chart(kind, entry=entry, frequencies_hz=self._display_frequencies(frequencies_hz))

    def baseline_chart(self, kind='power', *, entry=None, frequencies_hz=None):
        return self.baseline.chart(kind, entry=None if kind == 'power' else entry,
                                   frequencies_hz=self._display_frequencies(frequencies_hz))

    def capture(self, *, entry=None, frequencies_hz=None, frequency_scale=None):
        self.captured = (self.chart('power', entry=entry, frequencies_hz=frequencies_hz) if frequency_scale is None
                         else self.design.chart('power', entry=entry, frequencies_hz=frequencies_hz,
                                                frequency_scale=frequency_scale))
        self.show_capture = False
        return self.captured

    def toggle_capture(self):
        self.show_capture = self.captured is not None and not self.show_capture
        return self.show_capture

    def edit_equalizer(self, entry, band, **changes):
        if type(entry) is not int or not 0 <= entry < len(self.design.entries):
            raise ValueError('Select an active driver')
        settings = self.design.entries[entry].active_filter or MultipleEntryFilter()
        if not isinstance(settings, MultipleEntryFilter):
            raise ValueError('Use MultipleEntryFilter to edit the four bands')
        settings = settings.with_equalizer(band, **changes)
        self.design = self.design.with_entry(entry, active_filter=settings)
        self.marker_frequency_hz = settings.bands[band-1].frequency_hz or None
        return self.design

    def restore_slider(self, control, index, *, band=None):
        """Restore one focused control's baseline value, as the B key does."""
        if control == 'length_cm':
            self.design = self.design.with_length(index, self.baseline.segments[index].length_cm)
        elif control == 'area_cm2':
            sections = self.baseline.segments
            area = sections[index].throat_area_cm2 if index < len(sections) else sections[-1].mouth_area_cm2
            self.design = self.design.with_area(index, area)
        elif control in ('voltage', 'source_resistance', 'delay_cm', 'airflow_resistivity_mks'):
            self.design = self.design.with_entry(index, **{control: getattr(self.baseline.entries[index], control)})
        elif control in ('frequency_hz', 'q', 'gain_db') and band is not None:
            baseline = self.baseline.entries[index].active_filter or MultipleEntryFilter()
            if not isinstance(baseline, MultipleEntryFilter) or type(band) is not int or not 1 <= band <= 4:
                raise ValueError('Select a prepared Multiple Entry EQ slider')
            self.edit_equalizer(index, band, **{control: getattr(baseline.bands[band-1], control)})
        elif control in ('highpass_hz', 'lowpass_hz', 'highpass_parameter', 'lowpass_parameter'):
            baseline = self.baseline.entries[index].active_filter or MultipleEntryFilter()
            current = self.design.entries[index].active_filter or MultipleEntryFilter()
            if not isinstance(baseline, MultipleEntryFilter) or not isinstance(current, MultipleEntryFilter):
                raise ValueError('Select a prepared Multiple Entry crossover slider')
            if baseline.crossover.mode != current.crossover.mode:
                baseline = baseline.toggle_alignment()
            crossover = replace(current.crossover, **{control: getattr(baseline.crossover, control)})
            self.design = self.design.with_entry(index, active_filter=replace(current, crossover=crossover))
        else:
            raise ValueError('Select a baseline slider')
        return self.design
