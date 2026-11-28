"""Multiple Entry Horn Wizard acoustic coupling, in Hornresp's native units."""
from cmath import rect
from dataclasses import dataclass
from math import isfinite, log10, pi, sqrt
from typing import TYPE_CHECKING

from hornresp_drivers import mechanical_impedance
from hornresp_filter_settings import ActiveFilter
from hornresp_phase import frequency_grid, phase_outputs
from hornresp_topologies import NativeHornSegment, _matrix_product, horn_load, segment_transfer

if TYPE_CHECKING:
    from hornresp import DriverParameters, RearAirLoad, RearChamber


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
class EntryDriver:
    """One prepared Nd, ME1 or ME2 driver assembly with its own amplifier."""

    driver: 'DriverParameters'
    voltage: float = 2.83
    source_resistance: float = 0
    delay_cm: float = 0
    polarity: int = 1
    rear_chamber: 'RearChamber | RearAirLoad | None' = None
    duct: tuple[NativeHornSegment, ...] = ()
    active_filter: ActiveFilter | None = None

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
        if self.rear_chamber is not None and not isinstance(self.rear_chamber, (RearChamber, RearAirLoad)):
            raise ValueError('Use a prepared rear chamber or rear air load')
        if self.active_filter is not None and not isinstance(self.active_filter, ActiveFilter):
            raise ValueError('Use ActiveFilter for the band crossover and EQ')
        object.__setattr__(self, 'duct', tuple(self.duct))
        if any(not isinstance(s, NativeHornSegment) for s in self.duct):
            raise ValueError('Supply prepared acoustic sections from the diaphragm to its entry')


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
        if not all(isfinite(x) and x > 0 for x in (self.space_factor, self.sound_speed_cm_s, self.density_g_cm3)):
            raise ValueError('Air constants and radiation space must be positive and finite')
        object.__setattr__(self, 'segments', segments)
        object.__setattr__(self, 'entries', entries)
        object.__setattr__(self, 'entry_indices', indices)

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
        ducts = [path(entry.duct) for entry in self.entries]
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
            sources.append(10*d.force_factor*voltage/(coil*area))
            impedances.append(rear + (mechanical + d.force_factor**2/coil)*1e-5/area**2)
            amplifiers.append((voltage, coil))
        network = solve_entry_network(sources, impedances, main, ducts[1:], tail.throat_impedance)
        terminal, excursions = [], []
        for entry, (v, coil), q in zip(self.entries, amplifiers, network.driver_flows):
            d = entry.driver
            velocity = q*.01/d.area_cm2
            current = (v-d.force_factor*velocity)/coil
            terminal.append(v/current-entry.source_resistance if current else None)
            excursions.append(sqrt(2)*1000*abs(velocity)/omega)
        mouth = network.downstream_flow*tail.volume_velocity_ratios[-1]
        power = abs(mouth)**2 * tail.mouth_radiation_impedance.real * 1e-7
        pressure = sqrt(10*rho_c*power/(pi*self.space_factor))
        level = 20*log10(pressure/.00002) if pressure else -990.
        return MultipleEntryPoint(frequency_hz, network, mouth, power, level if level >= -200 else -990.,
                                  phase_outputs(mouth)[0], tuple(terminal), tuple(excursions))

    def sweep(self, frequencies_hz=None, *, driven_entry=None, frequency_scale=10):
        """Calculate the 10–20000 or 1–2000 Hz chart, or an explicit frequency list."""
        if frequencies_hz is None:
            if frequency_scale not in (1, 10):
                raise ValueError('The chart starts at 1 or 10 Hz')
            frequencies_hz = frequency_grid(frequency_scale)[11:-2]
        return tuple(self.calculate(f, driven_entry=driven_entry) for f in frequencies_hz)
