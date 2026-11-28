"""Prepared driver and chamber label controls from Hornresp's Loudspeaker Wizard."""
from dataclasses import dataclass, replace
from math import isfinite
from typing import TYPE_CHECKING

from hornresp_design import leakage_resistance_from_ql
from hornresp_driver_conversion import electromechanical_to_thiele_small_numeric
from hornresp_drivers import scale_driver_parameters
from hornresp_resize import _format_parameter
from hornresp_rounding import round_r8
from hornresp_special_offset import SpecialOffsetPort
from hornresp_topologies import NativeHornSegment

if TYPE_CHECKING:
    from hornresp import PassiveRadiator


_DRIVE = ('voltage', 'velocity', 'acceleration')
_DRIVE_DEFAULT = (2.83, .1, 100.)
_DRIVE_CAPTION = ('Eg', 'Vel', 'Acc')
_COILS = ('Bl', 'Bls', 'Blp')
_ISOBARIC = ('No', *(f'{n}s' for n in range(2, 10)), *(f'{n}p' for n in range(2, 10)))
_DISPLAY = ('fs', 'Qes', 'Qms', 'Qts', 'Vas')


def _next(value, choices):
    return choices[(choices.index(value)+1) % len(choices)]


@dataclass(frozen=True)
class WizardDriverControls:
    """Eg/Vel/Acc, dual voice coil, isobaric module and T/S display switches."""

    drive_mode: str = 'voltage'
    level: float = 2.83
    pmax_visible: bool = False
    coil: str = 'Bl'
    isobaric: str = 'No'
    display: str = 'fs'

    def __post_init__(self):
        if self.drive_mode not in _DRIVE or not isfinite(self.level) or self.level <= 0:
            raise ValueError('Select a drive mode and positive finite level')
        if self.coil not in _COILS or self.isobaric not in _ISOBARIC or self.display not in _DISPLAY:
            raise ValueError('Unknown Wizard driver label')
        if type(self.pmax_visible) is not bool:
            raise ValueError('Pmax visibility must be boolean')

    @property
    def drive_caption(self):
        return _DRIVE_CAPTION[_DRIVE.index(self.drive_mode)]

    @property
    def source_resistance_enabled(self):
        return self.drive_mode == 'voltage'

    def cycle_drive(self):
        if self.pmax_visible:
            return self
        drive_mode = _next(self.drive_mode, _DRIVE)
        return replace(self, drive_mode=drive_mode, level=_DRIVE_DEFAULT[_DRIVE.index(drive_mode)])

    def cycle_coils(self):
        return replace(self, coil=_next(self.coil, _COILS))

    def cycle_isobaric(self):
        return replace(self, isobaric=_next(self.isobaric, _ISOBARIC))

    def cycle_display(self):
        return replace(self, display=_next(self.display, _DISPLAY))

    def prepare_driver(self, driver):
        """Prepare effective coil and module parameters from a single raw driver."""
        from hornresp import DriverParameters

        if not isinstance(driver, DriverParameters):
            raise TypeError('Expected DriverParameters')
        if self.coil == 'Bl' and self.isobaric == 'No':
            return driver
        if driver.effective_driver_counts != (1, 1, 1, 1):
            raise ValueError('Driver controls require unscaled single-driver values')
        series = int(self.isobaric[0]) if self.isobaric.endswith('s') else 1
        parallel = int(self.isobaric[0]) if self.isobaric.endswith('p') else 1
        coil_mode = _COILS.index(self.coil)
        parameters = list(scale_driver_parameters(driver.area_cm2, driver.moving_mass_g, driver.compliance,
            driver.resistance, driver.force_factor, driver.mechanical_resistance, driver.inductance_mh,
            series, parallel, coil_mode=coil_mode))
        parameters[3] = round_r8(parameters[3], 2)
        lossy_coil = driver.lossy_coil
        if lossy_coil is not None:
            ratio = series / parallel
            r0, *rest = lossy_coil
            lossy_coil = (round_r8(r0*ratio, 2), *(v*ratio for v in rest))
        loss = driver.loss_compliance
        return DriverParameters(*parameters, loss_compliance=None if loss is None else loss/(series*parallel),
            lossy_coil=lossy_coil, lossy_inductance=driver.lossy_inductance,
            effective_driver_counts=(series, parallel, 1, 1))

    def displayed_thiele_small(self, driver, **air):
        """Return the selected figure from the entered driver sliders."""
        values = electromechanical_to_thiele_small_numeric(driver.area_cm2, driver.resistance,
            driver.force_factor, driver.compliance, driver.mechanical_resistance, driver.moving_mass_g, **air)
        qes, qms = values.qes_before_rounding, values.qms_before_rounding
        qts = qes * qms / (qes + qms)
        return _format_parameter((values.fs_hz, qes, qms, qts, values.vas_litres)[_DISPLAY.index(self.display)], 2)


@dataclass(frozen=True)
class WizardChamberControls:
    """Passive diaphragm and vent leakage settings retained by the Chamber panel."""

    passive_radiator: "PassiveRadiator | None" = None
    added_mass_mode: bool = False
    ql_slider: int | None = None

    def __post_init__(self):
        from hornresp import PassiveRadiator

        if type(self.added_mass_mode) is not bool:
            raise ValueError('Added Mass selection must be boolean')
        if self.passive_radiator is not None and (not isinstance(self.passive_radiator, PassiveRadiator)
                                                 or self.passive_radiator.count > 9):
            raise ValueError('Supply one through nine passive radiators')
        if self.ql_slider is not None and (type(self.ql_slider) is not int or not 1 <= self.ql_slider <= 201):
            raise ValueError('The QL slider ticks are 1 through 201')

    @property
    def leakage_q(self):
        return None if self.ql_slider is None else self.ql_slider / 10

    @property
    def leakage_caption(self):
        return 'Lossless' if self.ql_slider == 201 else 'QL'

    @property
    def passive_mass_caption(self):
        return 'Added Mass' if self.added_mass_mode else 'Mmp'

    def reset_ql(self):
        return replace(self, ql_slider=70)

    def cycle_passive_count(self):
        passive = self.passive_radiator
        if passive is None:
            raise ValueError('The chamber has no passive radiator')
        return replace(self, passive_radiator=replace(passive, count=passive.count % 9 + 1))

    def toggle_passive_mass(self):
        if self.passive_radiator is None:
            raise ValueError('The chamber has no passive radiator')
        return replace(self, added_mass_mode=not self.added_mass_mode)

    def edit_passive_mass(self, mass_g):
        passive = self.passive_radiator
        if passive is None:
            raise ValueError('The chamber has no passive radiator')
        if not isfinite(mass_g) or mass_g < 0:
            raise ValueError('Passive-radiator mass must be finite and nonnegative')
        name = 'added_mass_g' if self.added_mass_mode else 'moving_mass_g'
        return replace(self, passive_radiator=replace(passive, **{name: _format_parameter(mass_g, 2)}))

    def prepare_chamber(self, chamber, *, tuning_hz=None, compliance_native=None):
        """Apply the selected label values using the caller's vent tuning and compliance."""
        from hornresp import RearChamber

        if not isinstance(chamber, RearChamber):
            raise TypeError('Chamber controls require a RearChamber')
        if self.passive_radiator is not None:
            if chamber.passive_radiator is None:
                raise ValueError('Start from a prepared passive-radiator chamber')
            chamber = replace(chamber, passive_radiator=self.passive_radiator)
        if self.ql_slider is not None:
            if chamber.port_area_cm2 is None and chamber.passive_radiator is None:
                raise ValueError('QL applies to a vented or passive-radiator chamber')
            if self.ql_slider == 201:
                resistance = 0.
            else:
                if tuning_hz is None or compliance_native is None:
                    raise ValueError('Supply the prepared vent tuning and chamber compliance for QL')
                resistance = leakage_resistance_from_ql(self.leakage_q, tuning_hz, compliance_native)
            chamber = replace(chamber, leakage_resistance=resistance)
        return chamber


@dataclass(frozen=True)
class WizardPortControl:
    """Lp or Lpt control state with the entered primary and secondary apertures.

    For Lpt, area_cm2 is the outlet (Ap) and other_area_cm2 is the tapered
    inlet (Apt). For Lp, area_cm2 is the entry (Ap1 or Ap2) and
    other_area_cm2 is the adjoining horn or stub area.
    """

    kind: str
    area_cm2: float
    length_cm: float
    other_area_cm2: float | None = None
    profile: str = 'Cyl'
    end_correction: bool | None = None

    def __post_init__(self):
        if self.kind not in ('rear_vent', 'offset_vent', 'throat_adaptor', 'absorber'):
            raise ValueError('Select a rear vent, offset vent, throat adaptor or absorber port')
        if not all(isfinite(v) and v > 0 for v in (self.area_cm2, self.length_cm)):
            raise ValueError('Port area and length must be positive and finite')
        if self.other_area_cm2 is not None and not (isfinite(self.other_area_cm2) and self.other_area_cm2 > 0):
            raise ValueError('The other aperture area must be positive and finite')
        if self.profile not in ('Cyl', 'Con', 'Exp', 'Par') or self.kind == 'rear_vent' and self.profile != 'Cyl':
            raise ValueError('Select an eligible cylindrical, conical, exponential or parabolic port')
        enabled = (self.kind.endswith('_vent') and self.profile == 'Cyl'
                   if self.end_correction is None else self.end_correction)
        if type(enabled) is not bool or enabled and (not self.kind.endswith('_vent') or self.profile != 'Cyl'):
            raise ValueError('Extra end correction applies to a cylindrical vent')
        object.__setattr__(self, 'end_correction', enabled)

    @property
    def profile_caption(self):
        if self.kind.endswith('_vent'):
            return 'Lpt' if self.profile == 'Cyl' else self.profile
        return self.profile

    @property
    def record_values(self):
        area, length = _format_parameter(self.area_cm2, 2), _format_parameter(self.length_cm, 2)
        result = {29: area, 32: length}
        if self.kind == 'offset_vent' and self.profile != 'Cyl':
            result[33] = _format_parameter(self.segment().throat_area_cm2, 2)
        return result

    @property
    def record_captions(self):
        area = {'throat_adaptor': 'Ap1', 'absorber': 'Ap2'}.get(self.kind, 'Ap')
        result = {29: area, 32: self.profile_caption}
        if self.kind == 'offset_vent' and self.profile != 'Cyl':
            result[33] = 'Apt'
        return result

    def cycle(self):
        """Apply the original double-click on the active Lp or Lpt label."""
        if self.kind == 'rear_vent':
            return replace(self, end_correction=not self.end_correction)
        if self.kind == 'offset_vent':
            if self.profile == 'Cyl' and self.end_correction:
                return replace(self, end_correction=False)
            profile = _next(self.profile, ('Cyl', 'Con', 'Exp', 'Par'))
            return replace(self, profile=profile, end_correction=profile == 'Cyl')
        return replace(self, profile=_next(self.profile, ('Con', 'Cyl', 'Exp', 'Par')))

    def segment(self, adjoining_area_cm2=None):
        """Build the prepared acoustic segment for the active profile."""
        other = self.other_area_cm2 if adjoining_area_cm2 is None else adjoining_area_cm2
        if self.profile == 'Cyl':
            other = self.area_cm2
        if other is None:
            raise ValueError('Supply the other aperture area for the tapered port')
        inlet, outlet = (other, self.area_cm2) if self.kind.endswith('_vent') else (self.area_cm2, other)
        return NativeHornSegment(self.profile, inlet, outlet, self.length_cm)

    def offset_port(self):
        if self.kind != 'offset_vent':
            raise ValueError('Select an offset vent')
        segment = self.segment()
        return SpecialOffsetPort(segment.mouth_area_cm2, segment.length_cm,
                                 segment.throat_area_cm2 if self.profile != 'Cyl' else 0.,
                                 segment.profile, self.end_correction)

    def prepare_rear_chamber(self, chamber):
        from hornresp import RearChamber

        if self.kind != 'rear_vent' or not isinstance(chamber, RearChamber) or chamber.port_area_cm2 is None:
            raise ValueError('Supply a prepared vented RearChamber')
        return replace(chamber, port_area_cm2=self.area_cm2, port_length_cm=self.length_cm,
                       port_added_length_cm=0., port_extra_correction=self.end_correction)
