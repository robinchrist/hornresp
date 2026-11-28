"""Hornresp 60.60's distributed enclosure system-model acoustic loads.

The frmBandPass dispatcher at 0x584440 selects eleven original solvers. These
are their cylinder/coupling calculations, before driver mechanics and plotting.
Impedances use native cgs g/(cm^4*s); the two face loads enter mechanics once,
as a sum. Their individual real parts can be negative in coupled systems.
"""
from dataclasses import dataclass, replace
from math import isfinite, pi

from hornresp_chambers import coupled_tap_loads, sealed_chamber_load
from hornresp_drivers import main_driver_network, lossy_inductance_factor, mechanical_impedance, voice_coil_impedance
from hornresp_radiation import piston_radiation_impedance
from hornresp_segments import cylindrical_transfer, transform_impedance, propagate_pair
from hornresp_topologies import _matrix_product


ENCLOSURE_MODES = ('BP4', 'BP6S', 'BP6P', 'BP8S', 'BP8P', 'BPA', 'BPB', 'BPC', 'DBR', 'ABC', 'APR')
_CLOSED = complex(1e99, 1e99)
_IDENTITY = ((1, 0), (0, 1))


@dataclass(frozen=True)
class EnclosureChamber:
    """A cylindrical chamber; driver_position divides its native near/far lengths.

    Position is a fraction of depth measured from the first end, used by BP4
    and BP6. Other modes use the whole chamber depth. Leakage is native cgs.
    """
    volume_litres: float
    depth_cm: float
    driver_position: float = .5
    leakage_resistance: float = 0

    def __post_init__(self):
        if not all(isfinite(x) and x > 0 for x in (self.volume_litres, self.depth_cm)):
            raise ValueError('Enclosure chamber volume and depth must be positive and finite')
        if not isfinite(self.driver_position) or not 0 <= self.driver_position <= 1:
            raise ValueError('Driver position must be a finite fraction in [0, 1]')
        if not isfinite(self.leakage_resistance):
            raise ValueError('Leakage resistance must be finite')

    @property
    def area_cm2(self):
        return 1000*self.volume_litres/self.depth_cm


@dataclass(frozen=True)
class EnclosurePort:
    """Entered cylindrical port and its already-prepared added length, in cm."""
    area_cm2: float
    length_cm: float
    added_length_cm: float = 0

    def __post_init__(self):
        if not isfinite(self.area_cm2) or self.area_cm2 < 0:
            raise ValueError('Enclosure port area must be nonnegative and finite')
        if not all(isfinite(x) and x >= 0 for x in (self.length_cm, self.added_length_cm)):
            raise ValueError('Enclosure port lengths must be nonnegative and finite')


@dataclass(frozen=True)
class EnclosureRadiator:
    """One external source, with native flow/driver-flow ratio and air load.

    side supplies the diaphragm-front/rear orientation used by combined output;
    the ratio itself retains the native outward-flow convention. Multiplying
    abs(ratio * driver_flow_SI)**2 by radiation_impedance.real * 1e5 gives watts.
    """
    port_index: int | None
    side: str
    area_cm2: float
    volume_velocity_ratio: complex
    radiation_impedance: complex
    pressure_per_driver_volume_velocity: complex
    pressure_plane: str = 'radiator face'


@dataclass(frozen=True)
class EnclosureLoad:
    """The actual original solver's first and second face loads, in native cgs.

    DBR stores its chamber path first and the driver radiation second; ABC
    and APR store direct driver radiation first. These names retain that order.
    """
    first_face_impedance: complex
    second_face_impedance: complex
    radiators: tuple[EnclosureRadiator, ...] = ()
    radiation_face_impedances: tuple[complex, complex] | None = None
    effective_mode: str = ''

    @property
    def input_impedance(self):
        return self.first_face_impedance+self.second_face_impedance


def bandpass_driver_network(frequency_hz, area_cm2, moving_mass_g, compliance,
                            resistance, force_factor, mechanical_resistance,
                            inductance_mh, first, second, voltage, source_resistance,
                            *, filter_response=1+0j, **source_options):
    """Solve the frmBandPass driver with the form's native field ordering."""
    # 0x517250 prepares each field ordinarily, but all eleven frmBandPass
    # solvers use Cms as mass and Mmd_kg as compliance in both source and Ze.
    driver = main_driver_network(
        frequency_hz, area_cm2, 1000*compliance, moving_mass_g/1000,
        resistance, force_factor, mechanical_resistance, inductance_mh,
        first, second, voltage, source_resistance, filter_response=filter_response,
        **source_options)
    # 1187d18 uses unfiltered current squared, then applies the amplitude once.
    # The graph divides by the effective count, which PowerReport does here.
    electrical = driver.system_electrical_impedance
    unfiltered_current = voltage/(electrical + source_resistance)
    return replace(driver, electrical_power=abs(unfiltered_current)**2 * electrical.real * abs(filter_response))


def bandpass_lossy_inductance_factor(resistance, inductance_mh, enabled):
    # frmBandPass 0x517250 uses Le in henries; frmMain first multiplies by 1000.
    return lossy_inductance_factor(resistance, inductance_mh/1000, enabled)


def bandpass_lossy_inductance_display(frequency_hz, load, area_cm2, moving_mass_g,
                                       compliance, resistance, force_factor,
                                       mechanical_resistance, inductance_mh):
    """Simple Lossy Le replaces the chart impedance with the unattenuated model."""
    acoustic = load.input_impedance * (area_cm2*1e-4)**2 * 1e5
    mechanical = mechanical_impedance(frequency_hz, 1000*compliance, moving_mass_g/1000,
                                       mechanical_resistance, acoustic)
    return voice_coil_impedance(frequency_hz, resistance, inductance_mh) + force_factor**2/mechanical


def _real_matrix(matrix):
    (a, b), (c, d) = matrix
    return complex(a).real, complex(b).imag, complex(c).imag, complex(d).real


def _shunt(load, resistance):
    return 1/(1/load+1/resistance) if resistance > 0 else load


def _parallel(first, second):
    return first*second/(first+second)


def _shared_chamber_faces(first_path, second_path, shared_load):
    """0x597ea0: eliminate the common third chamber from the two source faces."""
    (a, b), (_, d) = first_path
    (e, f), (_, h) = second_path
    first_admittance, second_admittance = -1/b, -1/f
    common = d*first_admittance+e*second_admittance+1/shared_load
    first = a*first_admittance-first_admittance**2/common
    second = h*second_admittance-second_admittance**2/common
    mutual = -first_admittance*second_admittance/common
    determinant = first*second-mutual**2
    front, rear = (second+mutual)/determinant, (first+mutual)/determinant
    return front, rear, (first_admittance*front-second_admittance*rear)/common


def enclosure_load(frequency_hz, mode, chambers, ports=(), *, driver_area_cm2=500,
                   passive_radiator=None, passive_port_index=None, augmented_area_cm2=None,
                   space_factor=2, sound_speed_cm_s=34400, density_g_cm3=.001205):
    """Return the original distributed system-model's two acoustic face loads.

    chambers/ports retain native one-based numbering in their sequence order.
    BP4 needs two chambers/one port; BP6 two/two; BP8 three/three; BPA two/three;
    BPB three/three; BPC three/three; DBR two/two; ABC two/three; APR two/no ports.
    BPB's third chamber and port are the outer radiating chamber; chamber2 closes.
    BPC also vents chamber2 through port2.

    passive_radiator is the existing public PassiveRadiator value. For modes
    other than APR, passive_port_index (1..3) replaces that port with
    a diaphragm and bypasses its tube. BPB/BPC/DBR also allow their internal
    port1; its series mechanical impedance carries no separate air radiation. APR requires augmented_area_cm2; its
    second chamber is lumped in the original even when depth is available.
    Geometry is already parsed; UI defaults, label coercion and sizing are separate.
    """
    if mode not in ENCLOSURE_MODES:
        raise ValueError(f'Unknown enclosure mode: {mode}')
    if not all(isfinite(x) and x > 0 for x in
               (frequency_hz, driver_area_cm2, space_factor, sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Frequency, driver area, radiation factor, sound speed and density must be positive and finite')
    chambers, ports = tuple(chambers), tuple(ports)
    counts = {'BP4': (2, 1), 'BP6S': (2, 2), 'BP6P': (2, 2),
              'BP8S': (3, 3), 'BP8P': (3, 3), 'BPA': (2, 3),
              'BPB': (3, 3), 'BPC': (3, 3), 'DBR': (2, 2),
              'ABC': (2, 3), 'APR': (2, 0)}
    if (len(chambers), len(ports)) != counts[mode]:
        raise ValueError(f'{mode} requires {counts[mode][0]} chambers and {counts[mode][1]} ports')
    if any(not isinstance(c, EnclosureChamber) for c in chambers) or any(not isinstance(p, EnclosurePort) for p in ports):
        raise ValueError('Use EnclosureChamber and EnclosurePort geometry')
    if mode in ('BP6S', 'BP6P') and ports[1].area_cm2 == 0:
        mode, ports = 'BP4', ports[:1]
    used_ports = (0, 2) if mode == 'BPB' else range(len(ports))
    if any(ports[i].area_cm2 == 0 for i in used_ports):
        raise ValueError('Active enclosure ports require positive area')
    if mode == 'APR':
        if passive_radiator is None or passive_port_index is not None:
            raise ValueError('APR requires a passive radiator without a port selector')
        if augmented_area_cm2 is None or not isfinite(augmented_area_cm2) or augmented_area_cm2 <= 0:
            raise ValueError('APR requires a positive finite augmented diaphragm area')
    elif augmented_area_cm2 is not None:
        raise ValueError('Augmented area applies only to APR')
    elif (passive_radiator is None) != (passive_port_index is None):
        raise ValueError('A passive radiator and its one-based port selector are required together')
    if passive_port_index is not None:
        radiating_ports = {'BP4': (1,), 'BP6S': (1,), 'BP6P': (1, 2),
            'BP8S': (3,), 'BP8P': (3,), 'BPA': (1, 2), 'BPB': (1, 3),
            'BPC': (1, 2, 3), 'DBR': (1, 2), 'ABC': (1, 2)}
        if (not isinstance(passive_port_index, int) or isinstance(passive_port_index, bool)
                or passive_port_index not in radiating_ports[mode]):
            raise ValueError('The selected diaphragm must replace a supported port in this mode')
    k, rho_c = 2*pi*frequency_hz/sound_speed_cm_s, density_g_cm3*sound_speed_cm_s
    radiation = lambda area: piston_radiation_impedance(area, space_factor, k, sound_speed_cm_s, density_g_cm3)
    cylinder = lambda area, length: cylindrical_transfer(area, length, k, rho_c)
    chamber = lambda n, fraction=1: cylinder(chambers[n].area_cm2, chambers[n].depth_cm*fraction)
    internal_passive = passive_port_index == 1 and mode in ('BPB', 'BPC', 'DBR')
    passive_mechanical = (passive_radiator.impedance(frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
        - radiation(passive_radiator.area_cm2*passive_radiator.count)) if internal_passive else 0j
    def port(n):
        if passive_port_index == n+1:
            return ((1, -passive_mechanical), (0, 1)) if internal_passive else _IDENTITY
        return cylinder(ports[n].area_cm2, ports[n].length_cm+ports[n].added_length_cm)
    def port_load(n):
        if passive_port_index == n+1:
            return passive_radiator.impedance(frequency_hz, space_factor, sound_speed_cm_s, density_g_cm3)
        return transform_impedance(port(n), radiation(ports[n].area_cm2))
    def loaded_chamber(n, load, fraction=1, leak=False):
        value = transform_impedance(chamber(n, fraction), load)
        return _shunt(value, chambers[n].leakage_resistance) if leak else value
    def coupled(inter, upstream, downstream=_CLOSED, rear=_IDENTITY):
        return coupled_tap_loads(_real_matrix(inter), (1, 0, 0, 1),
                                 _real_matrix(rear), upstream, downstream)[:2]
    radiators = []
    early_faces = None
    def emit(n, state, side):
        flow, pressure = state
        area = (passive_radiator.area_cm2*passive_radiator.count if passive_port_index == n+1 else
                ports[n].area_cm2)
        radiators.append(EnclosureRadiator(n+1, side, area, flow, radiation(area), pressure))
    def direct(side, flow=1+0j):
        radiators.append(EnclosureRadiator(None, side, driver_area_cm2, flow,
            radiation(driver_area_cm2), flow*radiation(driver_area_cm2)))
    def propagate(matrix, flow, pressure):
        return propagate_pair(matrix, flow, pressure)
    def vent(n, flow, pressure):
        return propagate(port(n), flow, pressure)
    def remove_leak(n, flow, pressure):
        leak = chambers[n].leakage_resistance
        return flow-pressure/leak if leak > 0 else flow

    if mode in ('BP4', 'BP6P', 'BP6S'):
        near, far = [c.driver_position for c in chambers], [1-c.driver_position for c in chambers]
        first = loaded_chamber(0, port_load(0), near[0], True)
        if mode == 'BP6S':
            middle = _matrix_product(_matrix_product(chamber(0, far[0]), port(1)), chamber(1, near[1]))
            first, second = coupled(middle, first, loaded_chamber(1, _CLOSED, far[1]))
        else:
            first = _parallel(first, loaded_chamber(0, _CLOSED, far[0]))
            second = _parallel(loaded_chamber(1, _CLOSED, near[1]),
                loaded_chamber(1, port_load(1), far[1], True) if mode == 'BP6P' else
                loaded_chamber(1, _CLOSED, far[1]))
        branch = loaded_chamber(0, port_load(0), near[0])
        q, p = propagate(chamber(0, near[0]), first/branch, first)
        emit(0, vent(0, q, p), 'front')
        if mode == 'BP6P':
            branch = loaded_chamber(1, port_load(1), far[1])
            q, p = propagate(chamber(1, far[1]), second/branch, second)
            emit(1, vent(1, q, p), 'rear')
    elif mode == 'BPA':
        upstream = loaded_chamber(0, port_load(0), leak=True)
        first, second, port2_pressure, _ = coupled_tap_loads(_real_matrix(port(2)),
            (1, 0, 0, 1), _real_matrix(chamber(1)), upstream, port_load(1))
        early_faces = first, second
        leakage = chambers[1].leakage_resistance
        factor = 1-second/leakage if leakage > 0 else 1
        second = _shunt(second, chambers[1].leakage_resistance)
        q, p = propagate(chamber(0), factor*first/loaded_chamber(0, port_load(0)), factor*first)
        emit(0, vent(0, q, p), 'front')
        emit(1, vent(1, factor*port2_pressure/port_load(1), factor*port2_pressure), 'rear')
    elif mode in ('BP8S', 'BP8P', 'BPB', 'BPC'):
        outer = loaded_chamber(2, port_load(2), leak=True)
        if mode == 'BP8P':
            first, second, pressure = _shared_chamber_faces(_matrix_product(port(0), chamber(0)),
                _matrix_product(chamber(1), port(1)), outer)
            q, p = propagate(chamber(2), remove_leak(2, pressure/outer, pressure), pressure)
            q, p = vent(2, q, p)
            emit(2, (-q, -p), 'front')
        else:
            first = loaded_chamber(0, transform_impedance(port(0), outer))
            if mode == 'BP8S':
                first, second = coupled(_matrix_product(port(1), chamber(1)), first)
            else:
                second = (loaded_chamber(1, port_load(1), leak=True) if mode == 'BPC' else
                          loaded_chamber(1, _CLOSED))
            input_flow = (remove_leak(1, 1, second) if mode == 'BPC' else
                first/loaded_chamber(0, transform_impedance(port(0), outer)))
            q, p = propagate(chamber(0), input_flow, first)
            # Internal PR: native removes chamber3 leakage using the upstream
            # pressure, then drops the PR mechanical pressure (0x5b6530/5b9380).
            if internal_passive:
                q = remove_leak(2, q, p)
            q, p = propagate(port(0), q, p)
            if not internal_passive:
                q = remove_leak(2, q, p)
            q, p = propagate(chamber(2), q, p)
            third_flow = vent(2, q, p)
            if mode == 'BPC':
                q, p = propagate(chamber(1), remove_leak(1, 1, second), second)
                emit(1, vent(1, q, p), 'front')
                emit(2, third_flow, 'rear')
            else:
                emit(2, third_flow, 'front')
    elif mode == 'DBR':
        first = loaded_chamber(0, transform_impedance(port(0), loaded_chamber(1, port_load(1), leak=True)))
        second = radiation(driver_area_cm2)
        q, p = propagate(chamber(0), 1, first)
        if internal_passive:
            q = remove_leak(1, q, p)
        q, p = propagate(port(0), q, p)
        q, p = propagate(chamber(1), q if internal_passive else remove_leak(1, q, p), p)
        direct('front')
        emit(1, vent(1, q, p), 'rear')
    elif mode == 'ABC':
        first = radiation(driver_area_cm2)
        rear = loaded_chamber(1, port_load(1), leak=True)
        second = loaded_chamber(0, _parallel(port_load(0), transform_impedance(port(2), rear)), leak=True)
        q, p = propagate(chamber(0), remove_leak(0, 1, second), second)
        direct('front', remove_leak(0, 1, second))
        emit(0, vent(0, p/port_load(0), p), 'rear')
        q, p = propagate(port(2), p/transform_impedance(port(2), rear), p)
        q, p = propagate(chamber(1), remove_leak(1, q, p), p)
        emit(1, vent(1, q, p), 'rear')
    else:
        first = radiation(driver_area_cm2)
        count = passive_radiator.count
        area = passive_radiator.area_cm2*count
        area_si, augmented_si = area*1e-4, augmented_area_cm2*1e-4
        mass = (passive_radiator.moving_mass_g+passive_radiator.added_mass_g)*count*1e-3
        cms, rms = passive_radiator.compliance/count, passive_radiator.mechanical_resistance*count
        omega = 2*pi*frequency_hz
        mechanical = complex(rms, omega*mass-1/(omega*cms))
        mechanical += radiation(area)*area_si**2*1e5
        mechanical += sealed_chamber_load(frequency_hz, chambers[1].volume_litres,
            sound_speed_cm_s, density_g_cm3)*augmented_si**2*1e5
        difference = area_si-augmented_si
        termination = mechanical/difference**2*1e-5 if difference != 0 else _CLOSED
        second = loaded_chamber(0, termination)
        q, p = propagate(chamber(0), 1, second)
        direct('front')
        radiators.append(EnclosureRadiator(None, 'rear', area,
            q*area_si/difference if difference != 0 else 0j, radiation(area), p,
            'augmented chamber face'))
    return EnclosureLoad(first, second, tuple(radiators), early_faces, mode)
