"""Original Hypex form geometry, schematic and Save comparisons."""

import math
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_hypex_approximator import approximate_hypex
from hornresp_hypex_design import design_hypex_from_specifications, design_hypex_with_driver

ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / "analysis/recovery/hypex-approximator/native"
RUNTIME = NATIVE.parent.parent / "hypex-design/native"
ORACLE = RUNTIME / "oracle"
PROFILES = ("Con", "Exp", "Par")
SAVED_FIELDS = (4, 5, 6, 9, 10, 13, 14, 17, 18)


def native(case, profiles, *, lengths=None, areas=None, step=15, stage=0, percent=False,
           edits=(), controls=()):
    op = len(profiles) | (stage << 20) | (percent << 15)
    op |= sum(PROFILES.index(profile) << (4 + 2 * i) for i, profile in enumerate(profiles))
    op |= (lengths is not None) << 16
    op |= sum((entry is not None) << (12 + i) for i, entry in enumerate(areas or ()))
    lengths = tuple(lengths or ())
    areas = tuple(0 if entry is None else entry for entry in (areas or ()))
    length_inputs = (*lengths, *((0,) * (4 - len(lengths))))
    if edits:
        (index, step, mode), *tail = edits
        op |= (index << 17) | ((mode != "text") << 19) | ((mode == "drag") << 28)
        if tail:
            assert not lengths and len(tail) == 1
            index, value, mode = tail[0]
            op |= (index << 24) | ((mode != "text") << 26) | (1 << 27) | ((mode == "drag") << 29)
            length_inputs = (0, 0, 0, value)
    if controls:
        assert not lengths and not edits and 1 <= len(controls) <= 2
        actions = [part for action in controls for part in action]
        if len(actions) == 2:
            actions.extend((-1, 0))
        length_inputs = tuple(actions)
    packet = struct.pack("<I12d", op, *case, *length_inputs,
                         *areas, *((0,) * (3 - len(areas))), step)
    result = subprocess.run([str(ORACLE), str(RUNTIME / "vb-image.bin"), str(RUNTIME / "oa2k.image.bin"),
                             str(NATIVE / "helpers.bin"), str(NATIVE / "image.bin")],
                            input=packet, capture_output=True, timeout=5)
    if result.returncode:
        raise AssertionError(f"Original Hypex form returned {result.returncode}: {result.stderr!r}")
    return struct.unpack("<10d", result.stdout)


class ApproximationTests(unittest.TestCase):
    def test_design_to_form(self):
        designs = (
            design_hypex_from_specifications(40, 300, 100, 530, 6, 70),
            design_hypex_with_driver(30, 529, 145, 0.00024, 19, 5.5, 2.2, parameter=0.8),
        )
        for design in designs:
            direct = approximate_hypex(
                design.throat_area_cm2, design.mouth_area_cm2, design.length_cm, design.parameter,
                ("Con", "Exp", "Par"), junction_areas_cm2=(None, 500.125),
            )
            self.assertEqual(design.approximate(("Con", "Exp", "Par"), junction_areas_cm2=(None, 500.125)), direct)
            self.assertEqual(direct.segments[1].mouth_area_cm2, 500.13)

    def test_approximation_direct_calculator_arguments(self):
        from hornresp import calculate_horn, calculate_sweep, hypex_calculator_inputs

        design = design_hypex_from_specifications(40, 300, 100, 530, 6, 70)
        approximate = design.approximate(("Con", "Exp", "Par"))
        options = hypex_calculator_inputs(design, inductance_mh=0.4, distributed=False)
        options.pop("segments")
        self.assertEqual(calculate_horn(70, approximate, **options),
                         calculate_horn(70, approximate.segments, **options))
        self.assertEqual(calculate_sweep(approximate, **options),
                         calculate_sweep(approximate.segments, **options))

    def test_source_contour_and_manual_state(self):
        geometry = (100, 1700, 73.23, .5)
        horn = approximate_hypex(*geometry, ("Con", "Exp", "Par"),
                                 junction_areas_cm2=(None, 500.125))
        self.assertEqual(horn.source_geometry, geometry)
        self.assertEqual(horn.junction_areas_cm2, (None, 500.13))
        self.assertAlmostEqual(horn.source_area_at(73.23), 1700)
        self.assertAlmostEqual(horn.source_area_at(24.4), horn.preview_segments[0].mouth_area_cm2)
        with self.assertRaises(ValueError):
            horn.source_area_at(74)
        for index, value, mode in ((3, 15, "text"), (1, float("inf"), "text"), (1, 15, "bad")):
            with self.assertRaises(ValueError):
                horn.edit_length(index, value, mode=mode)
        with self.assertRaises(ValueError):
            approximate_hypex(*geometry).edit_length(0, 30)

    def test_unavailable_editor_controls(self):
        single = approximate_hypex(100, 1700, 73.23, .5)
        self.assertIs(single.change_count(1), single)
        with self.assertRaises(ValueError):
            single.toggle_area_mode(0)
        with self.assertRaises(ValueError):
            single.change_count(5)
        with self.assertRaises(ValueError):
            single.cycle_flare(1)
        with self.assertRaises(ValueError):
            single.change_count(2).edit_area(0, 300)

    def test_bounds_and_shape(self):
        for length, profiles, kwargs in (
            (30, (), {}),
            (30, ("Hyp",), {}),
            (30, ("Con",) * 5, {}),
            (30, ("Con", "Exp"), {"lengths_cm": (29, 2)}),
            (30, ("Con", "Exp"), {"lengths_cm": (.09, 29.91)}),
            (30, ("Con", "Exp"), {"junction_areas_cm2": (float("nan"),)}),
            (30, ("Con", "Exp"), {"integration_step_cm": 1.5}),
            (.02, ("Con", "Exp"), {}),
            (3200.01, ("Con",), {}),
        ):
            with self.subTest(length=length, profiles=profiles, kwargs=kwargs):
                with self.assertRaises(ValueError):
                    approximate_hypex(1, 2, length, .5, profiles, **kwargs)
        for s1, s2 in ((.009, 2), (1, 100000), (100, 10)):
            with self.assertRaises(ValueError):
                approximate_hypex(s1, s2, 10, .5)


@unittest.skipUnless((NATIVE / "helpers.bin").exists() and ORACLE.exists(), "build Approximator oracle")
class NativeApproximationTests(unittest.TestCase):
    def assert_comparison(self, case, profiles, *, lengths=None, areas=None, step=15):
        approx = approximate_hypex(*case, profiles, lengths_cm=lengths,
                                   junction_areas_cm2=areas, integration_step_cm=step)
        args = dict(lengths=lengths, areas=areas, step=step)
        count = len(profiles)
        preview = native(case, profiles, **args)
        expected_areas = (approx.preview_segments[0].throat_area_cm2,
                          *(segment.mouth_area_cm2 for segment in approx.preview_segments))
        for actual, expected in zip(preview[:count + 1], expected_areas):
            self.assertTrue(math.isclose(actual, expected, rel_tol=2e-12, abs_tol=2e-14),
                            (actual, expected))
        self.assertEqual(preview[5:5 + count], tuple(s.length_cm for s in approx.preview_segments))

        saved = native(case, profiles, stage=1, **args)
        self.assertEqual(saved[:2 * count + 1],
                         tuple(approx.record_values[i] for i in SAVED_FIELDS[:2 * count + 1]))
        flags = int(saved[9])
        self.assertEqual(flags & ((1 << 19) - 1), sum(1 << i for i in approx.record_values))
        caption_codes = (flags >> 19) & 255
        self.assertEqual(flags >> 27, sum(1 << i for i in approx.profile_captions))
        self.assertEqual({6 + 4 * i: PROFILES[((caption_codes >> (2 * i)) & 3) - 1]
                          for i in range(count)}, approx.profile_captions)

        for percent in (False, True):
            values = native(case, profiles, stage=2, percent=percent, **args)
            self.assertEqual(values[0], approx.original_volume_litres)
            first, second, third, fourth = values[1:5]
            self.assertEqual(((first + second) + third) + fourth, approx.approximate_volume_litres)
            label = b"".join(int(word).to_bytes(5, "little") for word in values[5:8]).rstrip(b"\0").decode()
            self.assertEqual(label, approx.volume_difference_text(percent=percent))
        return approx

    def assert_edit_comparison(self, profiles, edits, *, lengths=None, areas=None,
                               redraw=None, save=False, volume=False):
        case = (100, 1700, 73.23, .5)
        result = approximate_hypex(*case, profiles, lengths_cm=lengths, junction_areas_cm2=areas)
        for index, length, mode in edits:
            result = result.edit_length(index, length, mode=mode)
        native_args = dict(edits=edits, lengths=lengths, areas=areas)
        values = native(case, profiles, stage=4, **native_args)
        count = len(profiles)
        self.assertEqual(values[5:5 + count], tuple(segment.length_cm for segment in result.preview_segments))
        for actual, segment in zip(values[1:count + 1], result.preview_segments):
            self.assertTrue(math.isclose(actual, segment.mouth_area_cm2, rel_tol=2e-12, abs_tol=2e-14))
        if redraw is not None:
            self.assertEqual(bool(int(values[9]) >> 8), redraw)
        if save:
            saved = native(case, profiles, stage=5, **native_args)
            self.assertEqual(saved[:2 * count + 1],
                             tuple(result.record_values[i] for i in SAVED_FIELDS[:2 * count + 1]))
        if volume:
            values = native(case, profiles, stage=6, **native_args)
            first, second, third, fourth = values[1:5]
            self.assertEqual(values[0], result.original_volume_litres)
            self.assertEqual(((first + second) + third) + fourth, result.approximate_volume_litres)
        return result

    def test_original_length_enter_and_slider_neighbors(self):
        for count in (2, 3, 4):
            profiles = ("Con", "Exp", "Par", "Exp")[:count]
            for index in range(count):
                for value, mode in ((20.25, "text"), (40.3, "slider")):
                    with self.subTest(count=count, index=index, value=value, mode=mode):
                        self.assert_edit_comparison(profiles, ((index, value, mode),),
                                                    areas=(None, 510, None)[:count - 1])
        self.assert_edit_comparison(("Con", "Exp"), ((0, -10, "text"),), save=True)
        self.assert_edit_comparison(("Con", "Par", "Exp", "Par"),
                                    ((3, 90, "text"),), volume=True, save=True)

    def test_length_scroll_and_successive_edits(self):
        for count in (2, 3, 4):
            profiles = ("Con", "Exp", "Par", "Exp")[:count]
            for index in range(count):
                with self.subTest(count=count, index=index):
                    value = 18.43 if count == 4 else 36.8 if count == 2 else 24.58
                    self.assert_edit_comparison(profiles, ((index, value, "drag"),))
        arms = ("Con", "Exp", "Par", "Exp")
        self.assert_edit_comparison(arms, ((2, 30.37, "text"), (1, .01, "slider")),
                                    areas=(None, 940, None), save=True, volume=True)
        self.assert_edit_comparison(arms, ((1, 18.34, "text"), (1, 18.5, "slider")),
                                    areas=(250, None, 800), save=True, volume=True)
        self.assert_edit_comparison(arms, ((1, 18.34, "text"), (1, 18.5, "drag")),
                                    areas=(250, None, 800), save=True)
        self.assert_edit_comparison(arms, ((0, 19.35, "text"),),
                                    lengths=(19.01, 7.02, 33.12, 14.08), save=True)

    def test_same_tick_text_save_without_schematic_refresh(self):
        result = self.assert_edit_comparison(("Exp", "Par"), ((1, 36.6, "text"),),
                                             redraw=False, save=True, volume=True)
        self.assertEqual(result.segments[1].length_cm, 36.6)
        self.assertEqual(result.source_geometry[2], 73.23)
        self.assertEqual(result.schematic_segments[1].length_cm, 36.63)
        self.assertEqual(result.preview_segments[1].length_cm, 36.6)

    def assert_controls(self, case, profiles, actions, *, areas=None, labels=None, save=False, volume=False):
        result = approximate_hypex(*case, profiles, junction_areas_cm2=areas)
        for action, value in actions:
            kind, index = divmod(action, 4)
            if kind == 6:
                result = result.change_count(value)
            elif kind in (4, 5):
                result = result.cycle_flare(index, all_segments=kind == 5)
            elif kind == 3:
                result = result.toggle_area_mode(index)
            elif kind < 3:
                result = result.edit_area(index, value, mode=("text", "slider", "drag")[kind])
            else:
                result = result.edit_length(index, value, mode=("text", "slider", "drag")[kind - 7])
        got = native(case, profiles, areas=areas, controls=actions, stage=7)
        flags = int(got[9])
        count = flags & 7
        self.assertEqual(count, len(result.preview_segments))
        for segment, area in zip(result.preview_segments, got[1:count + 1]):
            self.assertTrue(math.isclose(area, segment.mouth_area_cm2, rel_tol=2e-12, abs_tol=2e-14))
        self.assertEqual(got[5:5 + count], tuple(s.length_cm for s in result.preview_segments))
        self.assertEqual(tuple(PROFILES[(flags >> (3 + 2 * i)) & 3] for i in range(4)),
                         result._all_profiles)
        self.assertEqual(tuple(bool(flags & (1 << (11 + i))) for i in range(count - 1)),
                         tuple(area is not None for area in result.junction_areas_cm2))
        if labels is not None:
            self.assertEqual(flags >> 14, labels)
        if save:
            got = native(case, profiles, areas=areas, controls=actions, stage=8)
            self.assertEqual(got[:2 * count + 1],
                             tuple(result.record_values[i] for i in SAVED_FIELDS[:2 * count + 1]))
            codes = (int(got[9]) >> 19) & 255
            self.assertEqual(tuple(PROFILES[((codes >> (i * 2)) & 3) - 1] for i in range(count)),
                             tuple(segment.profile for segment in result.segments))
        if volume:
            got = native(case, profiles, areas=areas, controls=actions, stage=9)
            first, second, third, fourth = got[1:5]
            self.assertEqual(got[0], result.original_volume_litres)
            self.assertEqual(((first + second) + third) + fourth, result.approximate_volume_litres)
        return result

    def test_original_area_mode_and_text(self):
        case = (100, 1700, 73.23, .5)
        profiles = ("Con", "Exp", "Par", "Con")
        for index, entry in enumerate((500.125, -5, 123456)):
            with self.subTest(junction=index):
                result = self.assert_controls(case, profiles, ((12 + index, 0), (index, entry)),
                                              labels=1 << (4 + index), save=True)
                self.assertEqual(result.junction_areas_cm2[index], (500.13, .01, 99999.99)[index])
        auto = approximate_hypex(*case, profiles).preview_segments[0].mouth_area_cm2
        held = self.assert_controls(case, profiles, ((12, 0), (32, 22.7)), labels=1 << 4)
        self.assertTrue(math.isclose(held.junction_areas_cm2[0], auto, rel_tol=2e-12))
        reset = self.assert_controls(case, profiles, ((12, 0), (32, 22.7)), areas=(400, None, None),
                                     labels=1 << 4)
        self.assertIsNone(reset.junction_areas_cm2[0])
        self.assertNotEqual(reset.preview_segments[0].mouth_area_cm2, auto)

    def test_original_area_slider_scroll_and_bounds(self):
        ordinary = (100, 1700, 73.23, .5)
        wide = (100, 99999.99, 73.23, .5)
        profiles = ("Con", "Exp", "Par", "Con")
        for index, kind, entered, drag, case, area in (
            (0, 1, 99, False, ordinary, 100), (0, 2, 99, True, ordinary, 99),
            (1, 1, 0, False, ordinary, 1), (1, 2, 0, True, ordinary, 1),
            (1, 1, 100000, False, ordinary, 2000), (1, 2, 100000, True, ordinary, 2000),
            (2, 1, 10000, False, wide, 10000), (2, 2, 10007, True, wide, 10010),
            (2, 1, 100000, False, wide, 99990), (2, 2, 100000, True, wide, 99990),
        ):
            with self.subTest(junction=index, entered=entered, drag=drag):
                manuals = tuple(100.125 if j == index else None for j in range(3))
                result = self.assert_controls(case, profiles, ((4 * kind + index, entered),),
                                              areas=manuals)
                self.assertEqual(result.junction_areas_cm2[index], area)
        for kind, expected in ((1, 10110), (2, 10100)):
            result = self.assert_controls(wide, profiles, ((2, 10115.125), (4 * kind + 2, 10100)),
                                          areas=(None, None, 2000))
            self.assertEqual(result.junction_areas_cm2[2], expected)

    def test_original_flare_cycles_and_count_retention(self):
        case = (100, 1700, 73.23, .5)
        profiles = ("Con", "Exp", "Par", "Con")
        for index, expected in enumerate(("Exp", "Par", "Con", "Exp")):
            result = self.assert_controls(case, profiles, ((16 + index, 0),), labels=1 << index)
            self.assertEqual(result.segments[index].profile, expected)
        all_par = self.assert_controls(case, profiles, ((21, 0), (24, 2)), areas=(None, 400, None),
                                       labels=0x7f, save=True, volume=True)
        self.assertEqual(tuple(s.profile for s in all_par.change_count(4).segments), ("Par",) * 4)
        restored = self.assert_controls(case, profiles, ((19, 0), (24, 1)), labels=0x7f)
        self.assertEqual(restored.change_count(4).segments[3].profile, "Exp")
        changed = self.assert_controls(case, profiles[:2], ((24, 4),), areas=(300,),
                                       labels=0x7f, save=True)
        self.assertEqual(changed.junction_areas_cm2, (None, None, None))
        self.assertEqual(tuple(s.length_cm for s in changed.segments), (18.3, 18.3, 18.33, 18.3))
        self.assert_controls(case, profiles, ((24, 1), (24, 3)), areas=(None, 400, None),
                             labels=0x7f)

    def test_menu_length_guard(self):
        for length, branch in ((.99, -1), (1, 1), (3200, 1), (3200.01, -2)):
            with self.subTest(length=length):
                case = (100, 1700, length, .5)
                original = native(case, ("Con",), stage=3)
                self.assertEqual(original[0], branch)
                if branch == 1:
                    self.assertEqual(approximate_hypex(*case).record_values[6], length)
                else:
                    with self.assertRaises(ValueError):
                        approximate_hypex(*case)

    def test_default_splits_and_flare_families(self):
        for length, profiles in (
            (73.23, ("Con",)),
            (72.5, ("Exp", "Par")),
            (72.75, ("Par", "Con", "Exp")),
            (73.23, ("Exp", "Con", "Par", "Exp")),
            (1, ("Exp", "Par", "Con", "Exp")),
            (3200, ("Con",)),
        ):
            with self.subTest(length=length, profiles=profiles):
                self.assert_comparison((100, 1700, length, .5), profiles)

    def test_manual_and_auto_junctions(self):
        geometry = (100, 1700, 73.23, .5)
        self.assert_comparison(geometry, ("Exp", "Par", "Con", "Exp"),
                               lengths=(19.01, 7.02, 33.12, 14.08),
                               areas=(500.005, None, 987.125))
        self.assert_comparison(geometry, ("Par", "Exp", "Con", "Par"),
                               areas=(-1, 123456, .005))
        self.assert_comparison(geometry, ("Exp", "Con", "Par", "Exp"),
                               areas=(None, 151.455, None))
        # A Manual area may contract relative to either original endpoint.
        self.assert_comparison(geometry, ("Con", "Par"), areas=(40,))

    def test_original_hypex_volume_branches(self):
        sentinel = 99999.99
        results = []
        for parameter in (0, 1, 100, math.nextafter(100, math.inf), 200,
                          math.nextafter(sentinel, -math.inf), sentinel,
                          math.nextafter(sentinel, math.inf)):
            with self.subTest(parameter=parameter):
                results.append(self.assert_comparison((1, sentinel, 321.8, parameter), ("Exp", "Par")))
        self.assertNotEqual(results[-2].original_volume_litres, results[-3].original_volume_litres)
        self.assertNotEqual(results[-2].original_volume_litres, results[-1].original_volume_litres)
        self.assert_comparison((25, 25, 9.9, 0), ("Exp", "Par", "Con"))
        self.assert_comparison((80, 2400, 31, 301), ("Con", "Con"), step=4)

    def test_contracting_sources_with_real_flare(self):
        self.assert_comparison((1700, 100, 71, 1), ("Exp", "Con"))
        self.assert_comparison((1300, 1000, 71, .5), ("Par", "Con", "Exp"))
        self.assert_comparison((150000, 50000, 71, 2), ("Con", "Exp", "Par"))
        self.assert_comparison((1700, 100, 71, 99999.99), ("Con", "Con"))

