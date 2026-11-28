"""Original frmBandPass dispatcher, acoustic face loads and mouth-flow captures."""
import cmath
from types import SimpleNamespace
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import PassiveRadiator
from hornresp_enclosures import (ENCLOSURE_MODES, EnclosureChamber, EnclosurePort,
                                enclosure_load)

ROOT = Path(__file__).resolve().parents[1]
ORACLE = ROOT/'analysis/recovery/enclosures/native'
MODES = {'BP4': (40, 2, 1), 'BP6S': (61, 2, 2), 'BP6P': (62, 2, 2),
    'BP8S': (81, 3, 3), 'BP8P': (82, 3, 3), 'BPA': (91, 2, 3),
    'BPB': (92, 3, 3), 'BPC': (93, 3, 3), 'DBR': (100, 2, 2),
    'ABC': (110, 2, 3), 'APR': (120, 2, 0)}
CALLS = []


def native_enclosure(mode, values, drive=None):
    if drive is None:
        packet = struct.pack('<I32d', MODES[mode][0], *values)
    else:
        packet = struct.pack('<I52d', MODES[mode][0] | 0x1000, *values, *drive)
    result = subprocess.run([str(ORACLE/'oracle'), str(ORACLE/'image.bin'),
        str(ORACLE/'helpers.bin')], input=packet, capture_output=True, timeout=5, check=True)
    output = struct.unpack('<10d', result.stdout)
    CALLS.append(dict(mode=mode, input_hex=packet.hex(), output_hex=result.stdout.hex()))
    return output


def parameters(frequency=100, positions=(.4, .6, .5), leakage=0, passive=0,
               added=0, scale=1, count=1, augmented=600):
    # Areas/depths are deliberately asymmetric; no enclosure symmetry assumptions.
    return [frequency,1000*scale,80,800*scale,60,600*scale,40,
            100*scale,10,120*scale,20,140*scale,30,*positions,
            added,added,added,leakage,leakage*.8,leakage*1.2,
            500*count,augmented,passive,(80+added)*count,.0003/count,2*count,0,0,0,0]


def python_enclosure(mode, values):
    _, chamber_count, port_count = MODES[mode]
    chambers = tuple(EnclosureChamber(values[1+2*i]*values[2+2*i]/1000,
        values[2+2*i], values[13+i], values[19+i]) for i in range(chamber_count))
    ports = tuple(EnclosurePort(values[7+2*i], values[8+2*i], values[16+i])
                  for i in range(port_count))
    options = {}
    if values[24] or mode == 'APR':
        options['passive_radiator'] = PassiveRadiator(values[22], values[25], values[26], values[27])
        if mode == 'APR':
            options['augmented_area_cm2'] = values[23]
        else:
            options['passive_port_index'] = int(values[24])
    return enclosure_load(values[0], mode, chambers, ports, **options)


class EnclosureContractTests(unittest.TestCase):
    def test_inventory_and_validation(self):
        self.assertEqual(set(ENCLOSURE_MODES), set(MODES))
        for values in ((0, 40), (30, 0), (30, 40, -.1), (30, 40, 1.1)):
            with self.assertRaises(ValueError):
                EnclosureChamber(*values)
        with self.assertRaises(ValueError):
            EnclosurePort(-1, 10)
        with self.assertRaises(ValueError):
            enclosure_load(100, 'BP4', (), ())
        with self.assertRaises(ValueError):
            python_enclosure('BP6S', parameters(passive=2))


@unittest.skipUnless((ORACLE/'oracle').exists(), 'Build private enclosure oracle first')
class EnclosureNativeTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual, expected, rel_tol=3e-11, abs_tol=2e-13),
                        f'{actual!r} != {expected!r}')

    def compare(self, mode, values):
        original = native_enclosure(mode, values)
        recovered = python_enclosure(mode, values)
        self.assertClose(recovered.first_face_impedance, complex(*original[:2]))
        self.assertClose(recovered.second_face_impedance, complex(*original[2:4]))
        early = recovered.radiation_face_impedances or (
            recovered.first_face_impedance, recovered.second_face_impedance)
        # The fixture injects a unit force and this explicit mechanical impedance.
        source_flow = 1/(sum(early)+.002+.003j)
        mouths = [r for r in recovered.radiators if r.port_index is not None or
                  (mode == 'APR' and r.side == 'rear')]
        for i, radiator in enumerate(mouths):
            self.assertClose(radiator.volume_velocity_ratio*source_flow,
                             complex(*original[4+2*i:6+2*i]))
        return recovered

    def test_all_native_modes(self):
        for mode in MODES:
            for frequency, scale in ((10, 1), (100, .7), (800, 1.3)):
                with self.subTest(mode=mode, frequency=frequency, scale=scale):
                    self.compare(mode, parameters(frequency, scale=scale))

    def test_original_leakage_and_prepared_added_length(self):
        for mode in MODES:
            for leakage, added in ((-.1, 0), (.07, 1.25)):
                with self.subTest(mode=mode, leakage=leakage):
                    self.compare(mode, parameters(173, leakage=leakage, added=added))

    def test_native_driver_positions_and_bp6_zero_port_fallback(self):
        for mode in ('BP4', 'BP6S', 'BP6P'):
            for positions in ((0, 0, .5), (1, 1, .5), (.13, .82, .5)):
                with self.subTest(mode=mode, positions=positions):
                    self.compare(mode, parameters(37, positions))
        for mode in ('BP6S', 'BP6P'):
            values = parameters()
            values[9] = 0
            recovered = self.compare(mode, values)
            self.assertEqual(recovered.effective_mode, 'BP4')

    def test_native_passive_substitutions(self):
        allowed = {'BP4': (1,), 'BP6S': (1,), 'BP6P': (1, 2), 'BP8S': (3,),
            'BP8P': (3,), 'BPA': (1, 2), 'BPB': (1, 3), 'BPC': (1, 2, 3),
            'DBR': (1, 2), 'ABC': (1, 2), 'APR': (0,)}
        for mode, selectors in allowed.items():
            for selector in selectors:
                for count in (1, 2):
                    with self.subTest(mode=mode, selector=selector, count=count):
                        self.compare(mode, parameters(73, leakage=.06, passive=selector,
                            added=8, count=count, augmented=600*count))

    def test_apr_area_difference_and_equal_area_native_sentinel(self):
        for area in (250, 500, 750):
            with self.subTest(area=area):
                self.compare('APR', parameters(51, augmented=area))


@unittest.skipUnless((ORACLE/'radiation.bin').exists(), 'Build private radiation oracle first')
class EnclosureRadiationNativeTests(unittest.TestCase):
    """Tail-entry fixture supplies asymmetric raw flows and independent air R."""
    def compare(self, mode, flows, resistances, selector, spacing=0, group=1, frequency=173):
        from hornresp import _enclosure_response
        from hornresp_enclosures import EnclosureLoad, EnclosureRadiator
        count = len(flows)
        padded_flows = (*flows, *([0j]*(3-count)))
        caches = (*resistances,0) if mode == 'ABC' else (0,*resistances,0)
        x = [frequency,spacing,group,selector,
             *[part for flow in padded_flows for part in (flow.real,flow.imag)],
             *caches,2,34400,1.205,*([0]*15)]
        packet = struct.pack('<I32d', MODES[mode][0], *x)
        result = subprocess.run([str(ORACLE/'oracle'), str(ORACLE/'image.bin'),
            str(ORACLE/'radiation.bin')], input=packet, capture_output=True, timeout=5, check=True)
        native_spl, native_phase = struct.unpack('<10d', result.stdout)[:2]
        CALLS.append(dict(mode=mode, boundary='prepared radiation tail',
            input_hex=packet.hex(), output_hex=result.stdout.hex()))
        # BP6P cache0 is driver radiation, caches1/2 are the actual port sources.
        sides = ('front','rear','rear')[:count]
        radiators = tuple(EnclosureRadiator(i+1,sides[i],100,flow,resistances[i],flow*resistances[i])
                         for i,flow in enumerate(flows))
        load = EnclosureLoad(0j,0j,radiators)
        main = SimpleNamespace(mechanical_impedance=1j,input_electrical_impedance=1j,
            system_current=1j,velocity=1j,volume_velocity=1e-6)
        selected = ({1:'port1',2:'port2',3:'front',4:'combined'} if mode=='ABC'
                    else {1:'front',2:'rear',4:'combined'})[selector]
        response = _enclosure_response(frequency,SimpleNamespace(mode=mode,spacing_group=group),
            load,main,1e-6,selected,spacing,2,34400,.001205)
        self.assertAlmostEqual(response.spl,native_spl,delta=2e-10,
            msg=f'{mode} selector{selector} group{group} spacing{spacing}; native phase={native_phase}')

    def test_native_selected_and_combined_two_sources(self):
        # Native BP6P air caches are one-based ports; use a harmless driver cache.
        for spacing in (0,31,200):
            for selector in (1,2,4):
                with self.subTest(selector=selector,spacing=spacing):
                    self.compare('BP6P',(1+.4j,-.5+1.8j),(.003,.005),selector,spacing)

    def test_native_abc_selectors_and_spacing_groups(self):
        cases = ((1+.4j,-.5+1.8j,2-.3j), (1+.4j,1+2j,-1-2j), (0j,0j,0j))
        for flows in cases:
            for spacing in (0,31,200):
                for group in (1,2,3):
                    with self.subTest(flows=flows,spacing=spacing,group=group):
                        self.compare('ABC',flows,(.001,.003,.005),4,spacing,group)
        for selector in (1,2,3):
            with self.subTest(selector=selector):
                self.compare('ABC',cases[0],(.001,.003,.005),selector)


if __name__ == '__main__':
    unittest.main()
