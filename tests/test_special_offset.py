"""Original 0x1135b80 acoustic loads, source and output selector comparisons."""
import cmath
from dataclasses import replace
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import PassiveRadiator
from hornresp_drivers import DriveLimits, lossy_inductance_factor, main_driver_network
from hornresp_special_offset import (
    SpecialOffset, SpecialOffsetOutput, SpecialOffsetPort, classify_special_offset_controls,
    special_offset_load, special_offset_output,
)
from hornresp_topologies import NativeHornSegment

ROOT=Path(__file__).resolve().parents[1]
ORACLE=ROOT/'analysis/recovery/special-offset/native'
CALLS=[]


def native(operation, values):
    packet=struct.pack('<I12d',operation,*values)
    r=subprocess.run([str(ORACLE/'oracle'),str(ORACLE/'image.bin'),str(ORACLE/'helpers.bin')],
                     input=packet,capture_output=True,timeout=5)
    CALLS.append(dict(operation=operation,input_hex=packet.hex(),output_hex=r.stdout.hex(),exit_code=r.returncode))
    if r.returncode or len(r.stdout)!=80:
        raise AssertionError(f'Original special-offset fixture failed: {r.returncode}, {r.stderr!r}')
    return struct.unpack('<10d',r.stdout)


def selection(values):
    f,mode,entry,profile,neck,volume,depth,leak,extra,area,length,throat=values
    p=('Con','Exp','Par','Cyl')[int(profile)]
    segments=tuple(NativeHornSegment('Con' if profile==3 else p,a,b,l) for a,b,l in
                   zip((100,200,400,500),(200,400,500,600),(30,25,50,40)))
    if profile==3: segments=tuple(NativeHornSegment('Cyl',100,100,s.length_cm) for s in segments)
    if entry>=10: segments=segments[:3]
    return SpecialOffset(segments,SpecialOffsetPort(area,0 if mode==1 else length,
        0 if mode==1 else throat,('Con','Exp','Par')[int(neck)],bool(extra) if mode==2 else False),
        int(entry)%10,('passive_radiator','vented','closed')[int(mode)-1],
        PassiveRadiator(area,80,.0003,2) if mode==1 else None,
        (volume,depth) if volume and depth else None,leak)


class SpecialOffsetTests(unittest.TestCase):
    def assertClose(self,a,b):
        self.assertTrue(cmath.isclose(a,b,rel_tol=3e-11,abs_tol=2e-12),f'{a!r} != {b!r}')

    def check(self,values):
        s=selection(values); a=special_offset_load(s,values[0],100)
        prefix=native(320,values)
        for actual,pair in zip((a.first_face_impedance,a.second_face_impedance,a.upstream_impedance,
                                a.downstream_impedance,a.side_branch_impedance),
                               (prefix[i:i+2] for i in range(0,10,2))):
            self.assertClose(actual,complex(*pair))
        output=native(321,values)
        main=main_driver_network(values[0],100,80,.0003,6,15,2,.5,
            a.first_face_impedance,a.second_face_impedance,2.83,.1)
        self.assertClose(main.volume_velocity*1e6,complex(*output[4:6]))
        self.assertClose(main.volume_velocity*a.side_volume_velocity_ratio*1e6,complex(*output[6:8]))
        if values[1]!=3:
            pressures=native(325,values)
            q=main.volume_velocity*1e6
            self.assertClose(q*a.first_face_impedance,complex(*pressures[2:4]))
            self.assertClose(q*a.side_pressure_per_driver_volume_velocity,complex(*pressures[4:6]))
        return a

    def test_three_selectors_profiles_and_driver_entries(self):
        for mode in (1,2,3):
            for entry in (1,2,11):
                for profile in (0,1,2,3):
                    for frequency in (37,273):
                        with self.subTest(mode=mode,entry=entry,profile=profile,f=frequency):
                            self.check((frequency,mode,entry,profile,0,0,0,0,0,80,10,0))

    def test_sealed_opposite_face_and_leakage_selection(self):
        for mode in (1,2):
            for entry in (1,2):
                for volume,depth in ((0,0),(30,45)):
                    for leakage in (-.1,.07):
                        self.check((173,mode,entry,0,0,volume,depth,leakage,0,80,10,0))

    def test_side_tapers_and_original_cylindrical_end_correction(self):
        for profile in (0,1,2):
            for frequency in (25,300):
                for throat in (0,80,140):
                    self.check((frequency,2,1,0,profile,0,0,0,1,80,13,throat))

    def test_original_source_options_and_radiated_power(self):
        flags_cases=(0,1,2,4,7,8,32,64,128,128|(1<<16),1024,2048)
        for code in range(6):
            mode,entry=1+code%3,1+code//3
            s=selection((100,mode,entry,0,0,0,0,0,0,80,10,0))
            load=special_offset_load(s,100,100)
            for flags in flags_cases:
                with self.subTest(mode=mode,entry=entry,flags=flags):
                    native_values=native(330+code,(100,80,.00025,6.25,15,2,.5,2.83,.1,flags,1,0))
                    limits=[100,50,10,80,5]
                    if flags>>16: limits[(flags>>16)-1]=.001
                    main=main_driver_network(100,100,80,.00025,6.25,15,2,.5,
                        load.first_face_impedance,load.second_face_impedance,2.83,.1,
                        series_count=2 if flags&8 else 1,parallel_count=3 if flags&8 else 1,
                        bl_multiplier=lossy_inductance_factor(6.25,.5,bool(flags&1)),
                        loss_compliance=.0002 if flags&2 else None,
                        lossy_coil=(6.25,.0003,.001,.03,20) if flags&4 else None,
                        drive_mode='velocity' if flags&32 else 'acceleration' if flags&64 else 'voltage',
                        drive_limits=DriveLimits(*limits) if flags&128 else None,
                        passive_branches=[('S',2,47,1.5),('S',8,100,.8),('S',1,22,2.2),('S',12,68,.3)] if flags&1024 else None,
                        le_cleach_components=(2,47,22,1.5,8,100,1,22,2.2,12,68,.3) if flags&2048 else None)
                    self.assertClose(main.volume_velocity*1e6,complex(*native_values[:2]))
                    self.assertClose(main.volume_velocity*load.side_volume_velocity_ratio*1e6,complex(*native_values[2:4]))
                    self.assertClose(main.front_acoustic_power,native_values[6])
                    if mode!=3:
                        self.assertClose(load.side_radiation_impedance.real*1e5*abs(main.volume_velocity*load.side_volume_velocity_ratio)**2,native_values[7])
                    self.assertClose(main.system_electrical_impedance,complex(*native_values[8:10]))

    def test_original_source_to_pressure_and_phase_selectors(self):
        cases = (
            (37, 1, 1, 'front', 0, 0),
            (173, 1, 2, 'rear', 0, 0),
            (273, 1, 2, 'combined', 175, 0),
            (100, 2, 1, 'front', 0, 32),
            (273, 2, 2, 'rear', 0, 64),
            (100, 2, 1, 'combined', 0, 0),
            (100, 2, 1, 'combined', 175, 0),
            (173, 3, 1, 'front', 0, 0),
        )
        for f, mode, entry, radiation, spacing, drive_flag in cases:
            with self.subTest(f=f, mode=mode, entry=entry, radiation=radiation,
                              spacing=spacing, drive_flag=drive_flag):
                geometry = selection((f,mode,entry,0,0,0,0,0,0,80,10,0))
                load = special_offset_load(geometry, f, 100)
                magnitude, filter_phase = (.73, .56) if not drive_flag else (1, 0)
                main = main_driver_network(f, 100, 80, .0003, 6, 15, 2, .5,
                    load.first_face_impedance, load.second_face_impedance, 2.83, .1,
                    drive_mode={0:'voltage', 32:'velocity', 64:'acceleration'}[drive_flag],
                    filter_response=cmath.rect(magnitude, filter_phase))
                front_flow = main.volume_velocity
                side_flow = front_flow*load.side_volume_velocity_ratio
                side_power = (0 if load.side_radiation_impedance is None else
                              load.side_radiation_impedance.real*1e5*abs(side_flow)**2)
                result = special_offset_output(f, main.front_acoustic_power, side_power,
                    front_flow, side_flow, main.drive_reference, filter_phase,
                    radiation=radiation, spacing_cm=spacing)
                flags = drive_flag | {'front':0, 'rear':512, 'combined':16384}[radiation]
                flags |= (1<<20) if spacing else 0
                expected = native(340+(entry-1)*3+mode-1,
                    (f,80,.0003,6,15,2,.5,2.83,.1,flags,magnitude,filter_phase))
                self.assertClose(front_flow*1e6, complex(*expected[6:8]))
                self.assertClose(side_flow*1e6, complex(*expected[8:10]))
                self.assertClose(main.front_acoustic_power, expected[4])
                if mode != 3:
                    self.assertClose(side_power, expected[5])
                for actual, reference in zip(
                    (result.pressure, result.spl_db, result.phase_degrees, result.reference_phase_radians),
                    expected[:4],
                ):
                    self.assertClose(actual, reference)

    def test_output_selector_exact_branches(self):
        cases = (
            # Selector, spacing, front/side flows, source, front/side powers, filter phase.
            (3, 0, 1+2j, 1+2j, 1, 1, 2, .91),  # Exact equal-flow cancellation.
            (3, 175, 1+2j, 1+2j, 1, 1, 2, .91),  # Spacing bypasses cancellation.
            (3, 0, 1j, 2j, 1, 1, 2, .91),  # Zero displayed phase, filter reference.
            (1, 0, 1+1j, 1+2j, -1-1j, 1, 2, 0),  # From +270 to -90 degrees.
            (2, 0, 1+1j, -1-1j, -1-1j, 1, 2, 0),  # Same wrap on rear.
            (1, 0, -1+1j, 1+2j, -1+1j, 1, 2, 0),  # From -270 to +90 degrees.
            (3, 0, 2+3j, 1+2j, -1-1j, 1, 2, 0),  # Same wrap on combined raw flow.
            (1, 0, 1, 1j, 1j, 0, 2, .91),  # Silence with nonzero bookkeeping power.
            (2, 0, 1, 1j, 1, 1, 1e-34, 0),  # Below -200 dB.
            (3, 0, 1, 1j, 1, 1e-27, 0, 0),  # Below 2 pPa, zero spacing.
            (3, 175, 1, 1j, 1, 1e-27, 0, 0),  # Same power/phase, no spacing-specific floor.
        )
        for mode, spacing, front, side, drive, front_power, side_power, filter_phase in cases:
            with self.subTest(mode=mode, spacing=spacing, front=front, side=side, drive=drive):
                result = special_offset_output(100, front_power, side_power,
                    front, side, drive, filter_phase, radiation=('front','rear','combined')[mode-1],
                    spacing_cm=spacing)
                expected = native(346, (mode, spacing, front.real, front.imag, side.real,
                    side.imag, drive.real, drive.imag, front_power, side_power, filter_phase, .25))
                if mode == 3 and front == side and spacing == 0:
                    self.assertEqual(expected[:4], (.125, -990, 0, .25))
                    self.assertTrue(result.cancelled)
                    self.assertEqual((result.pressure, result.spl_db, result.phase_degrees,
                                      result.reference_phase_radians), (0, -990, 0, 0))
                else:
                    self.assertFalse(result.cancelled)
                    self.assertAlmostEqual(result.pressure, expected[0], delta=max(1e-30, expected[0]*3e-11))
                    for actual, reference in zip(
                        (result.spl_db, result.phase_degrees, result.reference_phase_radians), expected[1:4],
                    ):
                        self.assertClose(actual, reference)

    def test_cancelled_and_zero_drive_chart_latches(self):
        previous = SpecialOffsetOutput(.125, 86.25, 13.5, -.5)
        cancelled = special_offset_output(100, 1, 2, 1+2j, 1+2j, radiation='combined',
                                          previous=previous)
        original = native(346, (3, 0, 1, 2, 1, 2, 1, 0, 1, 2, 0, -.5))
        self.assertEqual((cancelled.pressure, cancelled.spl_db, cancelled.phase_degrees,
                          cancelled.reference_phase_radians), original[:4])
        self.assertTrue(cancelled.cancelled)
        self.assertFalse(cancelled.zero_drive)

        cases = ((1, 'front', 0, 0x113fc7c), (2, 'rear', 0, 0x113f87f),
                 (3, 'combined', 0, 0x113ec94), (3, 'combined', 175, 0x113f3a9))
        for termination in (1, 2, 3):
            for selector, radiation, spacing, call_site in cases:
                with self.subTest(termination=termination, radiation=radiation, spacing=spacing):
                    original = native(347, (.125, 86.25, 13.5, -.5, selector, termination,
                                            spacing, 0, 0, 0, 0, 0))
                    result = special_offset_output(100, 0, 0, 0j, 0j, 0j, radiation=radiation,
                                                   spacing_cm=spacing, previous=previous, zero_drive=True)
                    self.assertEqual((result.pressure, result.spl_db, result.phase_degrees,
                                      result.reference_phase_radians), original[:4])
                    self.assertEqual(original[6], call_site)
                    self.assertEqual(result.cancelled, bool(original[7]))
                    self.assertTrue(result.zero_drive)

    def test_original_prepared_offset_control_classification(self):
        base = dict(topology='OD', closed_mouth=True, l34_cm=30, l45_cm=0,
                    rear_volume_litres=0, rear_length_cm=0, side_area_cm2=80,
                    side_value=10, side_caption='Lpt', area_caption='Ap',
                    secondary_area_cm2=0, secondary_value=0, l34_caption='L34')
        cases = (
            ({}, ('vented', 0xffff, False, False)),
            (dict(rear_volume_litres=31, rear_length_cm=23), ('vented', 0xffff, True, False)),
            (dict(topology='OD1', l34_cm=0, l45_cm=40), ('vented', 0xffff, False, False)),
            (dict(topology='OD1', l34_cm=0, l45_cm=40, rear_volume_litres=31, rear_length_cm=23),
             (None, 0, False, False)),
            (dict(topology='OD1'), (None, 0, False, False)),
            (dict(side_caption='Lp'), ('closed', 0, False, False)),
            (dict(side_caption='Lp', rear_volume_litres=31, rear_length_cm=23),
             ('vented', -1, True, False)),
            (dict(side_caption='Cmp', side_value=.0003, area_caption='Sp1'),
             ('passive_radiator', 0, False, False)),
            (dict(side_caption='Cmp', side_value=.0003, rear_volume_litres=31, rear_length_cm=23,
                  secondary_area_cm2=30, secondary_value=12), ('passive_radiator', 0, True, False)),
            (dict(side_caption='Cmp', side_value=.0003), ('vented', -1, False, False)),
            (dict(secondary_area_cm2=30, secondary_value=12), (None, 0, False, False)),
            (dict(topology='CH1', l34_caption='Con'), (None, 0xffff, False, True)),
            (dict(topology='CH1', l34_caption='Con', side_caption='Con'), (None, -1, False, True)),
            (dict(topology='CH1', l34_caption='Con', side_caption='Con', secondary_value=12),
             (None, 0xffff, False, True)),
            (dict(topology='CH1', l34_caption='Con', side_caption='Con', secondary_value=12, side_value=-10),
             (None, 0, False, False)),
            (dict(topology='CH1', l34_caption='Con', side_caption='Con', side_value=0), (None, 0, False, False)),
            (dict(topology='CH1'), (None, 0, False, False)),
            (dict(topology='CH1', l34_caption='Con', area_caption='Ap1'), (None, 0, False, False)),
            (dict(topology='CH1', l34_caption='Con', closed_mouth=False), (None, 0, False, False)),
            (dict(topology='Nd'), (None, 0, False, False)),
        )
        for changes, known in cases:
            with self.subTest(changes=changes):
                prepared = base | changes
                result = classify_special_offset_controls(**prepared)
                flags = ((prepared['l34_caption'] == 'L34') |
                         (2 if prepared['secondary_value'] else 0))
                packet = (('Nd', 'OD', 'OD1', 'CH1').index(prepared['topology']),
                          prepared['closed_mouth'], prepared['l34_cm'], prepared['l45_cm'],
                          prepared['rear_volume_litres'], prepared['side_area_cm2'],
                          prepared['secondary_area_cm2'], prepared['rear_length_cm'],
                          ('Lpt', 'Cmp', 'Lp', 'Con').index(prepared['side_caption']),
                          prepared['area_caption'] == 'Ap', flags, prepared['side_value'])
                original = native(348, packet)
                self.assertEqual(original[:3], (result.mode_code, result.side_branch_flag,
                                                -int(result.sealed_opposite_face)))
                self.assertEqual((result.mode, result.side_branch_flag, result.sealed_opposite_face,
                                  result.coupled_front), known)

    def test_contract_guards(self):
        s=selection((100,2,1,0,0,0,0,0,0,80,10,0))
        for kwargs in ({'entry_index':0},{'entry_index':3},{'mode':'unknown'},
                       {'mode':'passive_radiator'},{'segments':s.segments[:2]},
                       {'mode':'closed','sealed_front_chamber':(30,45)}):
            with self.assertRaises(ValueError): replace(s,**kwargs)
        for space in (0,3):
            with self.assertRaises(ValueError): special_offset_load(s,100,100,space)
