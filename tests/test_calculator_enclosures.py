"""Native enclosure loads/flows composed with source, selectors and sweep phase."""
import cmath
from dataclasses import replace
import math
import unittest

from hornresp import (DriverParameters, EnclosureChamber, EnclosurePort, EnclosureSelection,
    PassiveRadiator, calculate_horn, calculate_sweep)
from test_enclosures import MODES, native_enclosure, parameters
from test_drivers_native import native_driver
from test_native_oracle import native as native_main

DRIVER = DriverParameters(500,80,.0003,6,15,2,.5)


def selection(mode, values, **options):
    _, nc, np = MODES[mode]
    chambers = tuple(EnclosureChamber(values[1+2*i]*values[2+2*i]/1000,
        values[2+2*i], values[13+i], values[19+i]) for i in range(nc))
    ports = tuple(EnclosurePort(values[7+2*i],values[8+2*i],values[16+i]) for i in range(np))
    if values[24] or mode == 'APR':
        options['passive_radiator'] = PassiveRadiator(values[22],values[25],values[26],values[27])
        if mode == 'APR': options['augmented_area_cm2'] = values[23]
        else: options['passive_port_index'] = int(values[24])
    return EnclosureSelection(mode,chambers,ports,**options)


class CalculatorEnclosureTests(unittest.TestCase):
    def assertClose(self, actual, expected):
        self.assertTrue(cmath.isclose(actual,expected,rel_tol=3e-11,abs_tol=2e-13),(actual,expected))

    def test_native_load_source_and_external_flow_composition(self):
        for mode in MODES:
            for frequency,leakage in ((40,0),(173,.07),(800,0)):
                values=parameters(frequency,leakage=leakage)
                original=native_enclosure(mode,values)
                design=selection(mode,values)
                response=calculate_horn(frequency,design,DRIVER,source_resistance=.1)
                first,second=complex(*original[:2]),complex(*original[2:4])
                self.assertClose(response.horn.first_face_impedance,first)
                self.assertClose(response.horn.second_face_impedance,second)
                # The existing original driver fixture may sqrt a signed face power;
                # its electrical/flow outputs remain valid independent of that display.
                main=native_driver(104,(frequency,500,80,.0003,6,15,2,.5,
                    first.real,first.imag,second.real,second.imag))
                self.assertClose(response.driver.volume_velocity,complex(*main[8:10]))
                self.assertClose(response.driver.electrical_impedance,complex(*main[5:7]))
                early=response.horn.radiation_face_impedances or (first,second)
                if response.horn.radiation_face_impedances:
                    em=native_driver(104,(frequency,500,80,.0003,6,15,2,.5,
                        early[0].real,early[0].imag,early[1].real,early[1].imag))
                    flow=complex(*em[8:10])
                else: flow=response.driver.volume_velocity
                native_source=1/(sum(early)+.002+.003j)
                ports=[r for r in response.radiators if r.radiator.port_index is not None or
                       (mode == 'APR' and r.radiator.side == 'rear')]
                for i,r in enumerate(ports):
                    original_flow=complex(*original[4+2*i:6+2*i])
                    self.assertClose(r.volume_velocity,original_flow/native_source*flow)
                self.assertGreaterEqual(response.pressure,0)

    def test_selectors_and_signed_combined_phase(self):
        for mode in ('BP6P','BPA','BPC','DBR','ABC','APR'):
            design=selection(mode,parameters(100,leakage=.06))
            for output in (('front','port1','port2','combined') if mode == 'ABC' else ('front','rear','combined')):
                response=calculate_horn(100,design,DRIVER,radiation=output)
                if output != 'combined':
                    index=int(output[-1]) if output.startswith('port') else output=='rear'
                    watts=response.radiators[index].acoustic_power
                    self.assertClose(response.pressure,math.sqrt(1.205*344*watts/(2*math.pi)))
            sweep=calculate_sweep(design,DRIVER,radiation='combined')
            for i in (30,161,300):
                response=sweep.responses[i]
                flow=sum(r.volume_velocity*(1 if r.radiator.side=='front' else -1) for r in response.radiators)
                expected=native_main(73,flow.real,flow.imag,2.83,0,0,0,0)
                self.assertClose(sweep.phase_degrees[i],expected[0])

    def test_qualified_source_options_and_fallback_guards(self):
        design=selection('BP4',parameters())
        for options in ({'series_count':2},{'parallel_count':2},{'drive_mode':'velocity'},
                        {'temperature_c':30}):
            with self.assertRaises(ValueError):calculate_horn(100,design,DRIVER,**options)
        abc=selection('ABC',parameters())
        with self.assertRaises(ValueError):calculate_horn(100,abc,DRIVER,radiation='rear')
        values=parameters();values[9]=0
        fallback=selection('BP6P',values)
        self.assertEqual(calculate_horn(100,fallback,DRIVER).horn.effective_mode,'BP4')
        with self.assertRaises(ValueError):calculate_horn(100,fallback,DRIVER,radiation='rear')
        base=calculate_horn(100,design,DRIVER)
        filtered=calculate_horn(100,design,DRIVER,filter_response=.5+.5j)
        self.assertClose(filtered.mouth_volume_velocity,base.mouth_volume_velocity*(.5+.5j))
