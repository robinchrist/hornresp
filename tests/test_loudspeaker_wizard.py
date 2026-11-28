"""Original Loudspeaker Wizard editor slices and public calculator binding."""
from cmath import phase
from dataclasses import replace
from math import degrees, pi
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp import (DriverParameters, FrontChamber, HornDuct, PassiveRadiator, RearChamber,
                      calculate_horn, calculate_sweep)
from hornresp_direct_radiators import DirectRadiator, baffle_spacing
from hornresp_chart_sample import response_phase
from hornresp_filter_settings import ActiveFilter, Crossover, EqualizerBand
from hornresp_loudspeaker_boxplan import import_boxplan_wizard
from hornresp_loudspeaker_controls import WizardChamberControls, WizardDriverControls, WizardPortControl
from hornresp_loudspeaker_wizard import (
    DualOffsetDriveLimits, DualOffsetTLWizard, LoudspeakerWizard, calculate_dual_offset_tl,
    calculate_dual_offset_tl_chart, calculate_dual_offset_tl_sweep, export_loudspeaker_wizard_chart,
    loudspeaker_wizard_calculator_inputs, loudspeaker_wizard_filter_overlay,
    solve_dual_offset_acoustics, u_frame_cardioid, wizard_filter_available, _wizard_group_delay,
)
from hornresp_radiation import piston_radiation_impedance
from hornresp_chambers import port_end_corrections
from hornresp_profile_losses import normal_filled_segment_transfer, tal_percent_to_native
from hornresp_segments import cylindrical_transfer, transform_impedance
from hornresp_topologies import HornFilling, NativeHornSegment

ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / 'analysis/recovery/loudspeaker-wizard/native'
RUNTIME = NATIVE.parent.parent / 'hypex-design/native'
ORACLE = RUNTIME / 'oracle'
PROFILES = ('Con', 'Exp', 'Par')


def native(operation, flags, inputs):
    packet = struct.pack('<I12d', operation | flags << 8, *inputs, *((0.,) * (12-len(inputs))))
    result = subprocess.run([ORACLE, RUNTIME / 'vb-image.bin', RUNTIME / 'oa2k.image.bin',
                             NATIVE / 'helpers.bin', NATIVE / 'image.bin'],
                            input=packet, capture_output=True, timeout=5)
    if result.returncode:
        raise AssertionError(f'Original Loudspeaker Wizard returned {result.returncode}: {result.stderr!r}')
    return struct.unpack('<10d', result.stdout)


def geometry(lengths=(40., 20., 30., 15.), *, profile='Con'):
    areas = (100.125, 200.125, 300.125, 700.125, 700.125)
    return tuple(NativeHornSegment(profile, areas[i], areas[i+1], length)
                 for i, length in enumerate(lengths))


def endpoints(segments):
    return tuple(a for segment in segments for a in (segment.throat_area_cm2, segment.mouth_area_cm2))


class UFrameCardioidTests(unittest.TestCase):
    def test_original_auto_and_material_fit_for_both_orientations(self):
        for rear in (False, True):
            geometry = DirectRadiator('u_frame', 1000, 0 if rear else 20, 20 if rear else 0)
            spacing, _, _ = baffle_spacing(1000, 530, geometry.front_depth_cm, geometry.rear_depth_cm)
            source = (1000, 20, spacing, 344, 1.205)
            for resistivity in (None, 0, 5000, 20000, 99999.99):
                self.subTest(rear=rear, resistivity=resistivity)
                native_ra, native_rs, native_fr, native_tal, *_ = native(
                    16, rear + 2*(resistivity is None), (*source, resistivity or 0))
                result = u_frame_cardioid(geometry, 530, airflow_resistivity_mks=resistivity)
                self.assertAlmostEqual(result.acoustic_resistance_mks, native_ra, places=9)
                self.assertAlmostEqual(result.specific_resistance_mks, native_rs, places=10)
                self.assertEqual(result.filling.tal_percent, 100-abs(native_tal))
                self.assertEqual(result.filling.airflow_resistivity_mks, native_fr)
                self.assertEqual(result.thickness_cm, (100-abs(native_tal))*20/100)

    def test_cardioid_record_and_manual_transition(self):
        geometry = DirectRadiator('u_frame', 1000, 0, 20)
        initial = LoudspeakerWizard(geometry)
        auto = initial.set_cardioid_auto(True, 530)
        fit = auto.fit_cardioid_material(530, 80000)
        manual = fit.set_cardioid_auto(False)
        self.assertTrue(auto.cardioid_auto)
        self.assertFalse(manual.cardioid_auto)
        self.assertEqual(manual.save(), fit.save())
        self.assertEqual(manual.save().fillings[3],
                         (80000, -manual.cardioid.filling.tal_percent))
        with self.assertRaisesRegex(ValueError, 'Enable Filling'):
            initial.set_filling_enabled(False).set_cardioid_auto(True, 530)
        with self.assertRaisesRegex(ValueError, 'open U-frame'):
            u_frame_cardioid(DirectRadiator(), 530)
        with self.assertRaisesRegex(ValueError, 'too shallow'):
            u_frame_cardioid(DirectRadiator('u_frame', 1000, .11, 0), 530)

    def test_cardioid_binding_toggle_and_f9_grid(self):
        driver = DriverParameters(530, 80, .0005, 6, 15, 2, .7)
        geometry = DirectRadiator('u_frame', 1000, 0, 40)
        wizard = LoudspeakerWizard(geometry).set_cardioid_auto(True, driver.area_cm2)
        kwargs = loudspeaker_wizard_calculator_inputs(wizard, driver)
        self.assertEqual(kwargs['segments'].rear_filling, wizard.cardioid.filling)
        self.assertIsNone(kwargs['segments'].front_filling)
        dry = wizard.set_filling_enabled(False)
        dry_kwargs = loudspeaker_wizard_calculator_inputs(dry, driver, committed=True)
        self.assertEqual(dry_kwargs['segments'], geometry)
        self.assertEqual(wizard.save().fillings, dry.save().fillings)
        for selected, endpoint, count in ((wizard, 2000, 372), (dry, 20000, 533)):
            export = export_loudspeaker_wizard_chart(selected, driver, chart='spl')
            self.assertEqual(len(export.splitlines()), count+1)
            self.assertEqual(float(export.splitlines()[-1].split()[0]), endpoint)


def boxplan_record(*, mode='Nd', joint='S2', mouth='Open'):
    labels = ['parameter'] * 45
    labels[3], labels[8], labels[27] = mouth, joint, mode
    labels[6], labels[10], labels[14], labels[18] = 'conical', 'EXP', 'Parabolic', 'L45'
    labels[30] = 'AP'
    values = {
        0: ' 5.0', 1: '2,83', 2: '.225', 4: '101', 5: '202', 6: '18',
        8: '202', 9: '310', 10: '30', 12: '310', 13: '400', 14: '50',
        20: '530', 21: '17', 22: '3.4014e-4', 23: '2.5', 24: '89',
        25: '1.4', 26: '5.8', 27: '1', 28: '35', 34: '99999', 35: '1.07', 36: '23,6',
    }
    return 'Boxplan design\r\n' + '\r\n'.join(f'{label}={values.get(i, 0)}'
                                                for i, label in enumerate(labels))


class BoxplanWizardTests(unittest.TestCase):
    def test_import_keeps_original_geometry_and_driver_order(self):
        wizard = LoudspeakerWizard(geometry())
        loaded = import_boxplan_wizard(boxplan_record(), wizard)
        native_source = (101, 202, 202, 310, 310, 400, 0, 0, 18, 30, 50, 0)
        actual = native(17, 0, native_source)
        result = loaded.wizard.geometry
        self.assertEqual(endpoints(result), actual[:6])
        self.assertEqual(tuple(seg.length_cm for seg in result), actual[6:9])
        self.assertEqual(tuple(seg.profile for seg in result), ('Con', 'Exp', 'Par'))
        self.assertEqual(actual[9], 1)
        main = (530, 17, .00034, 2.5, 89, 1.4, 5.8, 35, 23.6)
        actual = native(17, 4, main)
        self.assertEqual((loaded.driver.area_cm2, loaded.driver.force_factor, loaded.driver.compliance,
                          loaded.driver.mechanical_resistance, loaded.driver.moving_mass_g,
                          loaded.driver.inductance_mh, loaded.driver.resistance,
                          loaded.wizard.rear_volume_litres, loaded.values[36]),
                         actual[:9])
        self.assertEqual(loaded.values[0], .5)
        self.assertEqual(loaded.values[1], 2.83)
        self.assertEqual(loaded.values[2], .23)
        self.assertEqual(loaded.values[34], 9999)
        self.assertEqual(loaded.values[35], 1.1)
        self.assertEqual(loaded.captions[30:32], ('Ap', 'Lpt'))
        kw = loaded.calculator_inputs(rear_chamber=RearChamber(10))
        self.assertEqual((kw['space_factor'], kw['voltage'], kw['source_resistance']), (.5, 2.83, .23))
        self.assertGreater(calculate_horn(100, **kw).spl, 0)

    def test_import_rebinds_a_prepared_port_when_dimensions_are_present(self):
        previous = LoudspeakerWizard(geometry(), port_control=WizardPortControl('rear_vent', 80, 22))
        text = boxplan_record().replace('AP=0\r\nparameter=0', 'AP=65\r\nparameter=19')
        loaded = import_boxplan_wizard(text, previous)
        self.assertEqual((loaded.wizard.port_control.area_cm2, loaded.wizard.port_control.length_cm), (65, 19))
        kw = loaded.calculator_inputs(rear_chamber=RearChamber(21, 80, 22))
        self.assertEqual((kw['rear_chamber'].volume_litres, kw['rear_chamber'].port_area_cm2,
                          kw['rear_chamber'].port_length_cm), (35, 65, 19))
        self.assertGreater(calculate_horn(85, **kw).spl, 0)

    def test_negative_imported_source_resistance_executes_the_original_voltage_branch(self):
        wizard = LoudspeakerWizard(geometry())
        for frequency, entered, prepared in ((85, '-1.235', -1.24), (135, '-10000', -9999.99)):
            with self.subTest(entered=entered):
                text = boxplan_record().replace('parameter=.225', f'parameter={entered}')
                imported = import_boxplan_wizard(text, wizard)
                kwargs = imported.calculator_inputs(rear_chamber=RearChamber(35))
                self.assertEqual(kwargs['source_resistance'], prepared)
                result = calculate_horn(frequency, **kwargs).main_driver
                reference = calculate_horn(frequency, **dict(kwargs, source_resistance=0)).main_driver
                driver = imported.driver
                electrical = reference.system_electrical_impedance
                motional = driver.force_factor**2/reference.mechanical_impedance
                original = native(20, 0, (frequency, kwargs['voltage'], prepared, driver.area_cm2,
                    driver.force_factor, motional.real, motional.imag, electrical.real, electrical.imag))
                self.assertAlmostEqual(result.system_current, complex(*original[:2]), places=13)
                self.assertAlmostEqual(result.volume_velocity, complex(*original[2:4]), places=14)
                self.assertAlmostEqual(result.terminal_voltage_magnitude,
                                       abs(complex(*original[:2])*complex(*original[4:6])), places=13)
                self.assertAlmostEqual(result.peak_displacement_mm, original[6], places=12)

    def test_ctrl_import_and_record_gates(self):
        wizard = LoudspeakerWizard(geometry())
        driver = DriverParameters(300, 49, .00045, 6, 10, 1.2, .7)
        text = boxplan_record(mouth='Clo')
        loaded = import_boxplan_wizard(text, wizard, driver, import_driver=False)
        self.assertIs(loaded.driver, driver)
        self.assertNotIn(20, loaded.values)
        self.assertTrue(loaded.wizard.closed_mouth)
        original = native(17, 7, (530, 17, .00034, 2.5, 89, 1.4, 5.8, 35, 23.6))
        self.assertEqual(original[:7], tuple(range(11,18)))
        self.assertEqual(original[7:], (35., 23.6, -1.))
        with self.assertRaisesRegex(ValueError, 'must be Nd'):
            import_boxplan_wizard(boxplan_record(mode='OD'), wizard)
        with self.assertRaisesRegex(ValueError, 'same segment junction mode'):
            import_boxplan_wizard(boxplan_record(joint='S2S'), wizard)
        with self.assertRaisesRegex(ValueError, '45'):
            import_boxplan_wizard(text + '\nextra\nextra', wizard)


class WizardLabelTests(unittest.TestCase):
    def test_driver_label_cycles_execute_the_native_handlers(self):
        labels = WizardDriverControls(level=4.)
        modes = ('voltage', 'velocity', 'acceleration')
        for previous in (1, 2, 3):
            original = native(18, 1, (previous, labels.level))
            labels = labels.cycle_drive()
            self.assertEqual((modes.index(labels.drive_mode)+1, labels.level), original[:2])
        limited = replace(labels, pmax_visible=True)
        self.assertIs(limited, limited.cycle_drive())
        self.assertEqual(native(18, 9, (1, limited.level))[:2], (1., limited.level))

        coils = ('Bl', 'Bls', 'Blp')
        for index, coil in enumerate(coils):
            labels = replace(labels, coil=coil).cycle_coils()
            self.assertEqual(labels.coil, coils[int(native(18, 0, (index,))[0])])

        for label, original_counts in (('No', (1, 1)), ('2s', (2, 1)), ('9s', (9, 1)),
                                       ('2p', (1, 2)), ('9p', (1, 9))):
            labels = replace(labels, isobaric=label).cycle_isobaric()
            series, parallel = native(18, 2, original_counts)[:2]
            expected = f'{int(series)}s' if series > 1 else f'{int(parallel)}p' if parallel > 1 else 'No'
            self.assertEqual(labels.isobaric, expected)

        display = ('fs', 'Qes', 'Qms', 'Qts', 'Vas')
        driver = DriverParameters(530, 80, .0005, 6, 15, 2, .7)
        for index, name in enumerate(display):
            labels = replace(labels, display=name).cycle_display()
            self.assertEqual(labels.display, display[int(native(18, 3, (index,))[0])])
            self.assertGreater(labels.displayed_thiele_small(driver), 0)

    def test_native_chamber_labels_and_calculator_binding(self):
        passive = PassiveRadiator(350, 85, .00025, 3, 8)
        controls = WizardChamberControls(passive)
        for count in range(1, 10):
            new = replace(controls, passive_radiator=replace(passive, count=count)).cycle_passive_count()
            self.assertEqual(new.passive_radiator.count, native(18, 4, (count,))[0])
        self.assertEqual(native(18, 7, ())[0], 1)
        self.assertEqual(native(18, 6, ())[0], 0)
        controls = controls.toggle_passive_mass().edit_passive_mass(23.125).cycle_passive_count()
        self.assertEqual(controls.passive_mass_caption, 'Added Mass')
        self.assertEqual(controls.passive_radiator.added_mass_g, 23.13)
        self.assertEqual(controls.passive_radiator.moving_mass_g, 85)
        self.assertEqual(controls.toggle_passive_mass().passive_mass_caption, 'Mmp')
        self.assertEqual(controls.reset_ql().ql_slider, native(18, 5, ())[0])
        self.assertEqual(controls.reset_ql().leakage_q, 7)

        chamber = RearChamber(45, passive_radiator=passive)
        driver = DriverParameters(530, 80, .0005, 6, 15, 2, .7)
        wizard = LoudspeakerWizard(DirectRadiator())
        driver_labels = WizardDriverControls(coil='Bls', isobaric='3s')
        kwargs = loudspeaker_wizard_calculator_inputs(wizard, driver, rear_chamber=chamber,
            driver_controls=driver_labels, chamber_controls=controls)
        effective = kwargs['driver']
        self.assertEqual((effective.area_cm2, effective.moving_mass_g, effective.resistance,
                          effective.force_factor, effective.effective_driver_counts),
                         (530, 240, 36, 90, (3, 1, 1, 1)))
        self.assertEqual(kwargs['rear_chamber'].passive_radiator, controls.passive_radiator)
        self.assertGreater(calculate_horn(75, **kwargs).spl, 0.)
        port = RearChamber(45, 55, 20, leakage_resistance=.1)
        lossless = WizardChamberControls(ql_slider=201)
        self.assertEqual(lossless.leakage_caption, 'Lossless')
        self.assertEqual(lossless.prepare_chamber(port).leakage_resistance, 0.)
        new = lossless.reset_ql().prepare_chamber(port, tuning_hz=45, compliance_native=.022)
        self.assertAlmostEqual(new.leakage_resistance, 7/(2*pi*45*.022))

    def test_native_port_label_cycles_and_saved_parameters(self):
        profiles = ('Cyl', 'Con', 'Exp', 'Par')
        for name in ('throat_adaptor', 'absorber'):
            for i, profile in enumerate(profiles):
                selected = WizardPortControl(name, 60, 22.115, 110, profile).cycle()
                self.assertEqual(selected.profile, profiles[int(native(19, 0, (i,))[0])])
                self.assertEqual(selected.record_values, {29: 60, 32: 22.12})

        selected = WizardPortControl('offset_vent', 60, 22.115, 110)
        for _ in range(5):
            code = 4 if selected.profile == 'Cyl' else profiles.index(selected.profile)
            original = native(19, 1 + 4*selected.end_correction, (code, 2, selected.area_cm2))
            selected = selected.cycle()
            expect = ('Cyl' if original[0] == 4 else profiles[int(original[0])])
            self.assertEqual((selected.profile, selected.end_correction), (expect, bool(original[1])))
            self.assertEqual(selected.record_values.get(33), None if expect == 'Cyl' else 110)
            if selected.end_correction:
                correction = port_end_corrections(selected.area_cm2, 2, True)[1]
                self.assertEqual(f'{correction:.2f}', f'{original[2]:.2f}')

    def test_native_path_for_three_and_four_segment_offset_vents(self):
        port = WizardPortControl('offset_vent', 60, 15, 85)
        driver = DriverParameters(530, 80, .0005, 6, 15, 2, .7)
        for count, topology in ((3, 'OD'), (4, 'OD1')):
            segments = geometry((40, 20.35, 17.13, 15))[:count]
            manual = LoudspeakerWizard(segments, topology, closed_mouth=True, port_control=port,
                                       path_length_cm=60)
            auto = manual.set_auto_path(True)
            original = native(19, 6, (count, 20.35, 17.13, 60))
            self.assertEqual((auto.path_length_cm, auto.path_auto), original[:2])
            toggled = auto.set_auto_path(False)
            original = native(19, 7, (count, 20.35, 17.13, auto.path_length_cm))
            self.assertEqual((toggled.path_length_cm, toggled.path_auto), original[:2])
            edited = toggled.edit_path(52.37)
            self.assertEqual(edited.save().path_length_cm, 52.4)
            changed = edited.cycle_port().cycle_port()
            kw = loudspeaker_wizard_calculator_inputs(changed, driver, radiation='combined', committed=True)
            self.assertEqual(kw['spacing_cm'], 52.4)
            self.assertEqual(kw['segments'].port.profile, 'Con')
            self.assertEqual(changed.save().captions[33], 'Apt')
            self.assertGreater(calculate_horn(100, **kw).spl, 0)
            front = loudspeaker_wizard_calculator_inputs(changed, driver, radiation='front')
            self.assertNotIn('spacing_cm', front)
        started = native(19, 3, (3, 20.35, 17.13, 60))
        self.assertEqual(started[:2], (60., 1.))

    def test_port_editors_bind_their_prepared_acoustic_geometry(self):
        driver = DriverParameters(530, 80, .0005, 6, 15, 2, .7)
        direct = LoudspeakerWizard(DirectRadiator(), port_control=WizardPortControl('rear_vent', 60, 22))
        chamber = RearChamber(45, 55, 20)
        before = loudspeaker_wizard_calculator_inputs(direct, driver, rear_chamber=chamber)
        after = loudspeaker_wizard_calculator_inputs(direct.cycle_port(), driver, rear_chamber=chamber)
        self.assertNotEqual(calculate_horn(75, **before).spl, calculate_horn(75, **after).spl)

        front = FrontChamber(1800, 120)
        serial = LoudspeakerWizard(geometry()[:2],
            port_control=WizardPortControl('throat_adaptor', 60, 22, profile='Par'))
        kw = loudspeaker_wizard_calculator_inputs(serial, driver, front_chamber=front)
        self.assertEqual(kw['front_neck'], NativeHornSegment('Par', 60, serial.geometry[0].throat_area_cm2, 22))
        self.assertNotEqual(calculate_horn(75, **kw).spl,
                            calculate_horn(75, **dict(kw, front_neck=None)).spl)

        stub = NativeHornSegment('Cyl', 110, 110, 16)
        sh = LoudspeakerWizard(geometry()[:2], topology='SH2',
                             port_control=WizardPortControl('absorber', 60, 22, profile='Exp'))
        kw = loudspeaker_wizard_calculator_inputs(sh, driver, stub=stub)
        self.assertEqual(kw['stub_neck'], NativeHornSegment('Exp', 60, 110, 22))
        self.assertGreater(calculate_horn(75, **kw).spl, 0)

        dual = DualOffsetTLWizard(geometry(), 'port',
                                port_control=WizardPortControl('offset_vent', 70, 14, 55))
        tapered = dual.cycle_port().cycle_port()
        explicit = calculate_dual_offset_tl(85, replace(tapered, port_control=None),
                                            driver, offset_port=NativeHornSegment('Con', 55, 70, 14))
        self.assertEqual(calculate_dual_offset_tl(85, tapered, driver), explicit)
        self.assertEqual(tapered.save().captions[32], 'Con')
        manual = tapered.set_auto_path(False).edit_path(31.61)
        self.assertEqual(manual.save().path_length_cm, 31.6)


def native_export_row(kind, values, *, decimal='.', filled=False):
    receipt = native(15, kind + 8*(decimal == ',') + 16*filled, values)
    data = b''.join(int(chunk).to_bytes(6, 'little') for chunk in receipt[3:])[:int(receipt[0])]
    return data + b'\r\n' if data else b'', receipt[2]


class LoudspeakerWizardTests(unittest.TestCase):
    def test_f9_exports_the_native_selected_fields_and_grid(self):
        wizard = LoudspeakerWizard(geometry((35., 55.)))
        driver = DriverParameters(530, 140, .00025, 6, 18, 3, 1.1)
        expected_header, final_index = native_export_row(4, ())
        _, last_hz = native_export_row(5, (0., 0., 0., 1.))
        rows = []
        for frequency in (1., last_hz):
            point = calculate_horn(frequency, wizard.geometry, driver)
            wrapped_phase, _ = response_phase(point, 'front', False)
            impedance = point.main_driver.system_electrical_impedance
            rows.append(((frequency, point.spl, wrapped_phase), (frequency, abs(impedance), degrees(phase(impedance))),
                         (frequency, point.main_driver.peak_displacement_mm)))
        for mode, file_format, branch, quantity in (
                ('spl', 'frd', 0, 0), ('ze', 'zma', 1, 1),
                ('displacement', 'txt', 2, 2), ('displacement', 'csv', 3, 2),
        ):
            data = export_loudspeaker_wizard_chart(
                wizard, driver, chart=mode, file_format=file_format, decimal=',', frequency_scale=1)
            lines = data.splitlines(keepends=True)
            self.assertEqual(len(lines), final_index + 3)
            if mode == 'spl':
                self.assertEqual(lines[0], expected_header)
            for line, values in zip((lines[1], lines[-1]), rows):
                self.assertEqual(line, native_export_row(branch, values[quantity], decimal=',')[0])

    def test_f9_filling_cap_and_second_driver(self):
        geometry = tuple(NativeHornSegment('Con', 150, 150, length) for length in (40, 26, 32))
        wizard = DualOffsetTLWizard(geometry, fillings=(None, HornFilling(380, 50), None))
        driver = DriverParameters(530, 140, .00025, 6, 18, 3, 1.1)
        data = export_loudspeaker_wizard_chart(
            wizard, driver, chart='displacement', driver_index=1, file_format='csv', decimal=',')
        lines = data.splitlines(keepends=True)
        _, final_index = native_export_row(4, (), filled=True)
        self.assertEqual(len(lines), final_index + 3)
        _, last_hz = native_export_row(5, (0., 0., 0., 10.), filled=True)
        for line, frequency in ((lines[1], 10.), (lines[-1], last_hz)):
            point = calculate_dual_offset_tl(frequency, wizard, driver)
            expected, _ = native_export_row(3, (frequency, point.driver_peak_displacements_mm[1]), decimal=',')
            self.assertEqual(line, expected)
        dry = export_loudspeaker_wizard_chart(wizard.set_filling_enabled(False), driver, chart='spl')
        self.assertEqual(len(dry.splitlines()), 534)

    def test_original_flare_events_and_save_transaction(self):
        names = ('Con', 'Exp', 'Par', 'Cyl')
        for profile_ids, selection, stepped, closed, ctrl, automatic in (
                ((0,), 0, False, False, False, ()), ((0,), 0, False, True, False, ()),
                ((3,), 0, True, False, False, ()), ((0, 1), 0, True, False, False, (False,)),
                ((0, 1), 0, True, False, False, (True,)), ((0, 1, 2), 1, False, False, True, (False, False)),
                ((0, 1, 2, 3), 2, True, False, True, (False, False, False)),
        ):
            with self.subTest(profile_ids=profile_ids, selection=selection, stepped=stepped, ctrl=ctrl):
                count = len(profile_ids)
                active = tuple(NativeHornSegment(names[choice], 100+i*100, 100+i*100 if choice == 3 else 200+i*100,
                                                 10+i*10) for i, choice in enumerate(profile_ids))
                editor = LoudspeakerWizard(active, stepped_segments=stepped, automatic_junctions=automatic,
                                           closed_mouth=closed, path_length_cm=12.3, rear_volume_litres=30.123)
                flags = stepped + 2*closed + 4*ctrl + sum(8 << i for i, flag in enumerate(automatic) if flag)
                result = native(13, flags, (selection+1, *profile_ids, *range(count+3, 7)))
                updated = editor.cycle_flare(selection, all_segments=ctrl)
                self.assertEqual(tuple(names.index(seg.profile) for seg in updated.geometry), result[:count])
                saved = updated.save()
                self.assertEqual(saved.values[28], 30.12)
                self.assertEqual(saved.path_length_cm, 12.3)
                self.assertEqual(tuple(saved.captions.values()),
                                 tuple('Con' if s.profile == 'Cyl' else s.profile for s in updated.geometry))
                if updated.geometry[selection].profile == 'Cyl':
                    self.assertEqual(updated.geometry[selection].throat_area_cm2,
                                     updated.geometry[selection].mouth_area_cm2)

    def test_original_auto_area_flags_and_stepped_boundaries(self):
        areas = 100., 200., 210., 300., 310., 400., 410., 500.
        lengths = 10., 20., 30., 40.
        for profile, auto_flags, stepped in (
                ('Con', 1, False), ('Con', 5, False), ('Con', 7, False), ('Con', 3, True),
                ('Exp', 2, False), ('Exp', 3, False), ('Par', 4, False), ('Par', 6, True),
        ):
            flags = tuple(bool(auto_flags & (1 << i)) for i in range(3))
            raw = tuple(NativeHornSegment(profile, areas[i*2], areas[i*2+1], length)
                        for i, length in enumerate(lengths))
            original = LoudspeakerWizard(raw, stepped_segments=stepped, automatic_junctions=flags)
            selected = flags.index(True)
            actual = original.set_auto_junction(selected, True)
            native_flags = stepped + 8*auto_flags + 256*PROFILES.index(profile)
            expected = native(14, native_flags, (*areas, *lengths))
            self.assertEqual(endpoints(actual.geometry), expected[:8])
        original = LoudspeakerWizard(geometry((20., 30., 40.)))
        edited = original.edit_area(0, 223.456)
        self.assertEqual((edited.geometry[0].mouth_area_cm2, edited.geometry[1].throat_area_cm2), (223.46, 223.46))
        automatic = edited.set_auto_junction(0, True)
        with self.assertRaisesRegex(ValueError, 'Manual'):
            automatic.edit_area(0, 200.)
        self.assertEqual(automatic.set_auto_junction(0, False).geometry, automatic.geometry)

    def test_original_filter_gate_and_power_overlay(self):
        for native_mode, drive_mode in enumerate(('voltage', 'voltage', 'velocity', 'acceleration')):
            for pmax_visible in (False, True):
                enabled = wizard_filter_available(drive_mode, pmax_visible=pmax_visible)
                self.assertEqual(enabled, native(11, native_mode * 2 + pmax_visible, ())[0])
        with self.assertRaisesRegex(ValueError, 'Pmax hidden'):
            loudspeaker_wizard_filter_overlay((100,), (90,), (0,), (0,), ActiveFilter(), pmax_visible=True)

        for settings, frequency, dry_phase in (
            (ActiveFilter(Crossover(1, lowpass_hz=80)), 100., -170.),
            (ActiveFilter(bands=(EqualizerBand(-11, 300, 1.1, 5),)), 300., 180.),
            (ActiveFilter(), 40., 180.),
        ):
            dry_spl, dry_delay = 93., 2.
            gain, angle = settings.response(frequency)
            lower = frequency - .1
            low, high = settings.response(lower)[1], settings.response(lower + .2)[1]
            native_spl, _, native_phase, native_delay, _, _, _, filter_delay, probe1, probe2 = native(
                12, 1, (frequency, gain, angle, low, high, dry_spl, dry_phase, dry_delay, 5., 7., 12.))
            overlay = loudspeaker_wizard_filter_overlay(
                (frequency,), (dry_spl,), (dry_phase,), (dry_delay,), settings)
            self.assertEqual(overlay.frequencies_hz, (frequency,))
            self.assertEqual((probe1, probe2), (lower, lower + .2))
            for actual, expected in ((overlay.spl_db, native_spl),
                                     (overlay.phase_degrees, native_phase),
                                     (overlay.group_delay_ms, native_delay),
                                     (overlay.filter_group_delay_ms, filter_delay)):
                self.assertAlmostEqual(actual[0], expected, places=11)

    def test_filter_overlay_preserves_original_wrap_and_delay_cleanup(self):
        from unittest.mock import patch

        with patch.object(ActiveFilter, 'response',
                          side_effect=lambda freq: (1., (-168 if freq < 100 else 179) * pi / 180)):
            overlay = loudspeaker_wizard_filter_overlay((100.,), (93.,), (170.,), (2.,), ActiveFilter())
        native_row = native(12, 1, (100., 1., 179*pi/180, -168*pi/180, 179*pi/180, 93., 170., 2.))
        self.assertAlmostEqual(overlay.phase_degrees[0], native_row[2], places=11)
        self.assertAlmostEqual(overlay.group_delay_ms[0], native_row[3], places=11)

        overlay = loudspeaker_wizard_filter_overlay(
            (10., 11., 12., 13., 20000.), (90.,)*5, (0.,)*5, (0., 0., 90., 0., 0.), ActiveFilter())
        self.assertEqual(overlay.group_delay_ms, (0.,)*5)

    def test_width_uses_original_heights_and_unit_mode(self):
        for volume_in_cc in (False, True):
            original = LoudspeakerWizard(geometry(), rear_volume_litres=70.123, volume_in_cc=volume_in_cc)
            edited = original.with_width(19.95, initial_width_cm=22)
            for width, entered in ((20., edited), (300., edited.with_width(400.)), (1., edited.with_width(.5))):
                with self.subTest(volume_in_cc=volume_in_cc, width=width):
                    expected = native(1, volume_in_cc, (*endpoints(original.geometry), 22., width, 70.123))
                    self.assertEqual(endpoints(entered.geometry), expected[:8])
                    self.assertEqual(entered.rear_volume_litres, expected[8])
                    self.assertEqual(tuple(s.length_cm for s in entered.geometry), (40, 20, 30, 15))

    def test_width_rejects_geometry_and_volume_limits(self):
        for areas, volume, cc in (((10., 99999.), 12., False), ((10., 20.), 99999., True)):
            original = LoudspeakerWizard((NativeHornSegment('Con', *areas, 10),),
                                         rear_volume_litres=volume, volume_in_cc=cc)
            expected = native(1, cc, (*areas, 0, 0, 0, 0, 0, 0, 10, 20, volume))
            self.assertEqual(expected[:2], areas)
            self.assertEqual(expected[8], volume)
            with self.assertRaisesRegex(ValueError, 'geometry limit'):
                original.with_width(20, initial_width_cm=10)

    def test_active_record_fields_and_volume(self):
        lengths = (40.125, 20.125, 30.125, 15.125)
        for count in range(1, 5):
            raw = geometry(lengths[:count])
            editor = LoudspeakerWizard(raw, rear_volume_litres=70.125, volume_in_cc=True)
            packet = (*endpoints(raw), *(0,)*(8-count*2), *lengths)
            receipt = native(2, count, packet)
            expected = receipt[:min(count*3, 9)]
            if count == 4:
                expected += native(2, count | 8, packet)[:3]
            values = editor.record_values
            self.assertEqual(tuple(values[k] for k in sorted(values) if k != 28), expected)
            self.assertEqual(sum(1 << k for k in values if k != 28), int(receipt[9]))
            self.assertEqual(values[28], native(6, 0, (70.125,))[0])
            self.assertEqual(editor.record_captions, {6+4*i: 'Con' for i in range(count)})
        cyl = NativeHornSegment('Cyl', 100, 100, 10)
        self.assertEqual(LoudspeakerWizard((cyl,)).record_captions, {6: 'Con'})

    def test_calculator_point_and_sweep_prepared_or_saved(self):
        driver = DriverParameters(530, 140, .00025, 6, 18, 3, 1.1)
        chamber = RearChamber(40)
        editor = LoudspeakerWizard(geometry((40.125,)), rear_volume_litres=41.125)
        for committed, volume in ((False, 41.125), (True, 41.13)):
            kwargs = loudspeaker_wizard_calculator_inputs(editor, driver, rear_chamber=chamber, committed=committed)
            segments = editor.committed_geometry if committed else editor.geometry
            expected = calculate_horn(100, segments, driver, replace(chamber, volume_litres=volume))
            self.assertEqual(calculate_horn(100, **kwargs), expected)
            sweep = calculate_sweep(**kwargs)
            self.assertEqual(sweep.responses[20], calculate_horn(sweep.responses[20].frequency_hz, **kwargs))
        for model, topology in ((DirectRadiator('flat_baffle', 850), 'normal'), (geometry((40, 20, 30)), 'OD1')):
            editor = LoudspeakerWizard(model, topology=topology)
            kwargs = loudspeaker_wizard_calculator_inputs(editor, driver)
            self.assertEqual(calculate_horn(100, **kwargs), calculate_horn(100, model, driver, topology=topology))


class DualOffsetTLWizardTests(unittest.TestCase):
    def test_fixed_and_moving_centre_redistribution_and_clamps(self):
        for starting_lengths in ((40., 20., 30., 15.), (10., 20., 55., 15.), (60., 20., 10.)):
            for fixed_centre in (False, True):
                lengths = starting_lengths
                editor = DualOffsetTLWizard(geometry(lengths), fixed_centre=fixed_centre)
                total = sum(lengths)
                centre = lengths[0] + lengths[1] / 2
                for request in (33., 200., .1):
                    with self.subTest(lengths=lengths, fixed_centre=fixed_centre, request=request):
                        expected = native(4, fixed_centre, (lengths[0], request, lengths[2],
                                                          lengths[3] if len(lengths)==4 else 0., total, centre))
                        editor = editor.edit_l23(request)
                        lengths = tuple(s.length_cm for s in editor.segments)
                        for result, original in zip(lengths, expected):
                            self.assertAlmostEqual(result, original, places=12)
                        self.assertAlmostEqual(sum(lengths), total, places=12)
                        centre = expected[4]

    def test_auto_s3_and_manual_transition(self):
        for index, profile in enumerate(PROFILES):
            for areas in ((200., 700.), (700., 200.), (200., 200.)):
                segments = geometry(profile=profile)
                segments = (segments[0], replace(segments[1], throat_area_cm2=areas[0]),
                            replace(segments[2], mouth_area_cm2=areas[1]), segments[3])
                editor = DualOffsetTLWizard(segments, auto_s3=True).edit_l23(29.5)
                lengths = tuple(s.length_cm for s in editor.segments)
                expected = native(5, index, (*areas, *lengths[1:3]))[1]
                self.assertEqual(editor.segments[1].mouth_area_cm2, expected)
                self.assertEqual(editor.segments[2].throat_area_cm2, expected)
                manual = editor.set_auto_s3(False).edit_l23(16)
                self.assertEqual(manual.segments[2].throat_area_cm2, expected)
                manual = manual.edit_s3(255.125)
                self.assertEqual(manual.record_values[9], 255.13)
                self.assertEqual(manual.record_values[12], 255.13)

    def test_auto_path_rounding_and_port_exclusion(self):
        for mode, lengths in (('open', (40, 20, 30.05)), ('open', (40, 20.1, 30, 15)),
                              ('mass_load', (40, 20.1, 30, 15)), ('port', (40, 20.1, 30, 15))):
            editor = DualOffsetTLWizard(geometry(lengths), termination=mode)
            padded = (*lengths, *(0,)*(4-len(lengths)))
            flag = 2 if mode == 'port' else 0
            self.assertEqual(editor.path_length_cm, native(3, 1 | flag, (*padded, 2.75))[0])
            manual = replace(editor.set_auto_path(False), manual_path_cm=2.75)
            self.assertEqual(manual.edit_l23(35).path_length_cm, native(3, flag, (*padded, 2.75))[0])
            self.assertEqual(manual.set_auto_path(True).path_length_cm, editor.path_length_cm)


class DualOffsetPhysicalTests(unittest.TestCase):
    def test_prepared_native_two_port_acoustic_solution(self):
        cases = (
            (0, -3, .07, .18, .6, .25, .8, .24, .34, -.04, .48, .08),
            (0, .9, .11, -.09, 1.4, .18, .7, .16, 0, 0, .21, -.12),
            (.04, -.43, .03, .16, .12, .09, 2.4, .37, .15, -.01, 0, 0),
        )
        for raw in cases:
            expected = native(7, 0, raw)
            closed, downstream = complex(*raw[:2]), complex(*raw[2:4])
            middle = cylindrical_transfer(1, raw[4], 1, raw[5])
            tail = cylindrical_transfer(1, raw[6], 1, raw[7])
            sources = complex(*raw[8:10]), complex(*raw[10:12])
            actual = solve_dual_offset_acoustics(sources, (.31+.28j, .47-.51j), closed,
                                                 middle, downstream, (tail,))
            pairs = (*actual.entry_pressures, *actual.driver_flows, actual.line_exit_flow)
            for result, original in zip(pairs, zip(expected[::2], expected[1::2])):
                self.assertAlmostEqual(result, complex(*original), places=13)

    def test_native_voltage_series_parallel_and_terminations(self):
        driver = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)
        cases = (
            ('open', 'parallel', 50., .2, 150., 0., 0., 2.),
            ('open', 'series', 378., 1., 150., 0., 0., 1.),
            ('open', 'parallel', 99., 0., 170., 12., 170., 4.),
            ('mass_load', 'series', 46., .3, 150., 12., 75., 2.),
            ('port', 'parallel', 261., .8, 150., 12., 75., 2.),
            ('port', 'series', 121., .4, 140., 14., 86., .5),
        )
        for termination, wiring, frequency, rg, area, tail4, area4, space in cases:
            with self.subTest(termination=termination, wiring=wiring, frequency=frequency, space=space):
                segments = tuple(NativeHornSegment('Cyl', area, area, length) for length in (30., 20., 33.))
                if tail4:
                    segments += (NativeHornSegment('Cyl', area4, area4, tail4),)
                wizard = DualOffsetTLWizard(segments, termination)
                port = NativeHornSegment('Cyl', 65, 65, 17) if termination == 'port' else None
                packet = (frequency, 2.83, rg, 30, 20, 33, area, tail4, area4, 17, 65, space)
                flags = (wiring == 'series') | ((2 if port else int(bool(tail4))) << 1)
                expected = native(8, flags, packet)
                chart = native(8, flags | 8, packet)
                actual = calculate_dual_offset_tl(frequency, wizard, driver, wiring=wiring,
                                                  source_resistance=rg, offset_port=port, space_factor=space)
                flows = (*actual.driver_volume_velocities, actual.mouth_volume_velocity)
                for result, pair in zip(flows, zip(expected[:6:2], expected[1:6:2])):
                    self.assertAlmostEqual(result, complex(*pair)*1e-6, places=13)
                self.assertAlmostEqual(abs(actual.electrical_impedance), expected[6], places=10)
                self.assertAlmostEqual(degrees(phase(actual.electrical_impedance)), expected[7], places=10)
                for result, original in zip(actual.driver_peak_displacements_mm, expected[8:]):
                    self.assertAlmostEqual(result, original, places=11)
                ordered_spl = (actual.front_spl_db, *actual.rear_spl_db, actual.combined_spl_db)
                for result, original in zip(ordered_spl, chart[:4]):
                    self.assertAlmostEqual(result, original, places=8)
                outlet = port if port else segments[-1]
                load = piston_radiation_impedance(outlet.mouth_area_cm2, space,
                    2*pi*frequency/34400, 34400, .001205)*1e5
                self.assertAlmostEqual(actual.mouth_pressure, load*actual.mouth_volume_velocity, places=10)

    def test_native_individual_rear_chambers_and_port_outputs(self):
        driver = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)
        wizard = DualOffsetTLWizard(tuple(NativeHornSegment('Cyl', 150, 150, length)
                                         for length in (30, 20, 33)))
        packet = (50, 2.83, .2, 30, 20, 33, 150, 0, 0, 17, 65, 2)
        chambers = (RearChamber(18, depth_cm=22),
                    RearChamber(18, 65, 17, depth_cm=22),
                    RearChamber(18, 65, 17),
                    RearChamber(18, 65, 17, port_extra_correction=True))
        for chamber, flags in zip(chambers, (16, 32, 48, 48+512)):
            with self.subTest(chamber=chamber):
                expected = native(8, flags | 8, packet)
                actual = calculate_dual_offset_tl(50, wizard, driver, source_resistance=.2, rear_chamber=chamber)
                for result, original in zip((actual.front_spl_db, *actual.rear_spl_db, actual.combined_spl_db), expected):
                    self.assertAlmostEqual(result, original, places=9)

    def test_native_line_and_offset_port_flare_profiles(self):
        driver = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)
        packet = (50, 2.83, .2, 30, 20, 33, 150, 12, 75, 17, 65, 2)
        for profile, flag in zip(PROFILES, (64, 64+128, 64+256)):
            with self.subTest(mid_section=profile):
                wizard = DualOffsetTLWizard((NativeHornSegment('Con', 90, 150, 30),
                    NativeHornSegment(profile, 150, 195, 20), NativeHornSegment('Con', 195, 300, 33)))
                expected = native(8, flag, packet)
                actual = calculate_dual_offset_tl(50, wizard, driver, source_resistance=.2)
                self.assertAlmostEqual(actual.mouth_volume_velocity, complex(*expected[4:6])*1e-6, places=13)
        segments = tuple(NativeHornSegment('Cyl', area, area, length)
                         for area, length in ((150, 30), (150, 20), (150, 33), (75, 12)))
        wizard = DualOffsetTLWizard(segments, 'port', auto_path=False)
        for profile, flag in zip(('Cyl', *PROFILES), (512, 64, 64+128, 64+256)):
            with self.subTest(port=profile):
                correction = profile == 'Cyl'
                port = NativeHornSegment(profile, 65 if correction else 65*.62, 65, 17)
                expected = native(8, flag | 4 | 8 | 1024, packet)
                actual = calculate_dual_offset_tl(50, wizard, driver, source_resistance=.2,
                                                  offset_port=port, port_end_correction=correction)
                for result, original in zip((actual.front_spl_db, *actual.rear_spl_db, actual.combined_spl_db), expected):
                    self.assertAlmostEqual(result, original, places=9)

    def test_native_filling_coefficients_and_both_load_orientations(self):
        cases = (('Con', 100, 200, 40, 1), ('Exp', 200, 100, -35, 2),
                 ('Par', 100, 200, 100, 3), ('Con', 100, 100, -67, 4))
        for profile, start, end, tal, index in cases:
            matrix = normal_filled_segment_transfer(profile, start, end, 45, 95, 1500, tal_percent=tal)
            (a,b), (c,d) = matrix
            for reverse in (False, True):
                out = native(10, reverse, (95, PROFILES.index(profile), start, end, 45,
                                            tal_percent_to_native(tal), 1500, .1, .2, index))
                for coefficient, real_imag in zip((a,b,c,d), zip(out[:8:2], out[1:8:2])):
                    self.assertAlmostEqual(coefficient, complex(*real_imag), places=11)
                load = transform_impedance(((d,b),(c,a)) if reverse else matrix, .1+.2j)
                self.assertAlmostEqual(load, complex(*out[8:]), places=11)

    def test_native_filled_dual_flow_and_editor_bypass(self):
        driver = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)
        dry = DualOffsetTLWizard((NativeHornSegment('Con', 90, 150, 30),
            NativeHornSegment('Exp', 150, 195, 20), NativeHornSegment('Con', 195, 300, 33)))
        for segment, tal in enumerate((40, -35, 100)):
            wizard = dry.edit_filling(segment, airflow_resistivity_mks=1500, tal_percent=tal)
            source = (95, 2.83, .2, 30, 20, 33, 150, tal_percent_to_native(tal), 1500, 17, 65, 2)
            expected = native(8, 64 | 128 | (segment+1) << 18, source)
            response = calculate_dual_offset_tl(95, wizard, driver, source_resistance=.2)
            self.assertAlmostEqual(response.mouth_volume_velocity, complex(*expected[4:6])*1e-6, places=13)
            self.assertAlmostEqual(abs(response.electrical_impedance), expected[6], places=10)
        all_filled = wizard.edit_filling(0, airflow_resistivity_mks=750, all_segments=True)
        self.assertEqual(all_filled.filling_record_values,
                         ((750, 100), (750, 100), (750, 100), (0., ' -0')))
        self.assertEqual(all_filled.set_filling_enabled(False).filling_record_values,
                         all_filled.filling_record_values)
        self.assertEqual(calculate_dual_offset_tl(95, dry, driver),
                         calculate_dual_offset_tl(95, all_filled.set_filling_enabled(False), driver))

    def test_native_forced_modes_and_independent_pmax_xmax(self):
        driver = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)
        wizard = DualOffsetTLWizard(tuple(NativeHornSegment('Cyl', 150, 150, length)
                                         for length in (30, 20, 33)))
        modes = ((1, 'velocity', False, None),
                 (2, 'acceleration', True, None),
                 (3, 'voltage', True, DualOffsetDriveLimits(12, 1.5)),
                 (3, 'voltage', False, DualOffsetDriveLimits(12, 5.5)),
                 (3, 'voltage', True, DualOffsetDriveLimits(12, 99.9)))
        for flag, mode, series, limits in modes:
            with self.subTest(mode=mode, limits=limits):
                control = (flag << 16) | series
                xmax = limits.peak_displacement_mm if limits else 0
                pmax = limits.power_w if limits else 0
                packet = (50, .2, .2, 30, 20, 33, 150, xmax, pmax, 17, 65, 2)
                pure = native(8, control, packet)
                chart = native(8, control | 8 | 5 << 11, packet)
                actual = calculate_dual_offset_tl(50, wizard, driver, voltage=.2, source_resistance=.2,
                    wiring='series' if series else 'parallel', drive_mode=mode, drive_limits=limits)
                flows = (*actual.driver_volume_velocities, actual.mouth_volume_velocity)
                for result, pair in zip(flows, zip(pure[:6:2], pure[1:6:2])):
                    self.assertAlmostEqual(result, complex(*pair)*1e-6, places=13)
                for result, original in zip(actual.driver_peak_displacements_mm, pure[8:]):
                    self.assertAlmostEqual(result, original, places=11)
                for result, original in zip((actual.front_spl_db, *actual.rear_spl_db, actual.combined_spl_db), chart):
                    self.assertAlmostEqual(result, original, places=9)
                self.assertAlmostEqual(actual.phase_degrees(), chart[4], places=10)
                self.assertEqual(actual.excursion_limited, (bool(int(chart[9])&1), bool(int(chart[9])&2)))

    def test_native_single_and_two_stage_throat_necks(self):
        driver = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)
        wizard = DualOffsetTLWizard(tuple(NativeHornSegment('Cyl', 150, 150, length)
                                         for length in (30, 20, 33)))
        necks = HornDuct(83, 12), HornDuct(91, 9)
        for count, series in ((1, False), (2, True)):
            flags = 16384 | ((count==2) << 15) | series
            packet = (50, 2.83, .2, 30, 20, 33, 150, 0, 0, 17, 65, 2)
            expected = native(8, flags, packet)
            actual = calculate_dual_offset_tl(50, wizard, driver, source_resistance=.2,
                wiring='series' if series else 'parallel', throat_necks=necks[:count])
            flows = (*actual.driver_volume_velocities, actual.mouth_volume_velocity)
            for result, pair in zip(flows, zip(expected[:6:2], expected[1:6:2])):
                self.assertAlmostEqual(result, complex(*pair)*1e-6, places=13)
            self.assertAlmostEqual(abs(actual.electrical_impedance), expected[6], places=10)
        port = replace(wizard, segments=(*wizard.segments, NativeHornSegment('Cyl', 100, 100, 11)),
                       termination='port', fillings=None)
        with self.assertRaisesRegex(ValueError, 'shared neck controls'):
            calculate_dual_offset_tl(50, port, driver, throat_necks=necks[:1],
                                     offset_port=NativeHornSegment('Cyl', 65, 65, 17))

    def test_native_power_phase_selectors_and_delay_array(self):
        driver = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)
        wizard = DualOffsetTLWizard(tuple(NativeHornSegment('Cyl', 150, 150, length)
                                         for length in (30, 20, 33)))
        chart = calculate_dual_offset_tl_chart(wizard, driver, radiation='combined',
                                               frequency_scale=10, source_resistance=.2)
        self.assertEqual(len(chart.responses), 533)
        self.assertEqual(chart.responses[-1].frequency_hz, 20000)
        self.assertEqual(len(chart.delay_chart(per_period=True).delay), 532)
        f = chart.responses[138].frequency_hz
        packet = (f, 2.83, .2, 30, 20, 33, 150, 0, 0, 17, 65, 2)
        for selector, mode in ((1, 'rear1'), (2, 'rear2'), (3, 'combined'), (5, 'front')):
            expected = native(8, 8 | selector << 11, packet)
            self.assertAlmostEqual(chart.responses[138].phase_degrees(mode), expected[4], places=10)
        lower = native(8, 8 | 3 << 11, (f-.1, *packet[1:]))[4]
        upper = native(8, 8 | 3 << 11, ((f-.1)+.2, *packet[1:]))[4]
        self.assertAlmostEqual(chart.group_delay_ms[138], native(9, 0, (lower, upper, 10))[0], places=8)

    def test_native_wizard_delay_unwrap_and_spacing_boundaries(self):
        for low, high, scale in ((-135, 135, 10), (-160, 155, 1), (160, -155, 20), (12, 10, 10)):
            native_delay = native(9, 0, (low, high, scale))[0]
            self.assertAlmostEqual(_wizard_group_delay(low, high, scale), native_delay, places=12)

    def test_dual_native_frequency_grid_and_saved_geometry_binding(self):
        driver = DriverParameters(100, 25, .001, 6, 8, 2, 1.2)
        wizard = DualOffsetTLWizard(geometry((40.125, 20.125, 30.125)))
        sweep = calculate_dual_offset_tl_sweep(wizard, driver, committed=True)
        point = sweep[25]
        self.assertEqual(point, calculate_dual_offset_tl(point.frequency_hz, wizard, driver, committed=True))
        self.assertNotEqual(point, calculate_dual_offset_tl(point.frequency_hz, wizard, driver))


if __name__ == '__main__':
    unittest.main()
