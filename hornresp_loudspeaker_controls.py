"""Prepared driver and chamber label controls from Hornresp's Loudspeaker Wizard."""
from dataclasses import dataclass, replace
from math import isfinite
from typing import TYPE_CHECKING

from hornresp_design import leakage_resistance_from_ql
from hornresp_driver_conversion import electromechanical_to_thiele_small_numeric
from hornresp_drivers import scale_driver_parameters
from hornresp_resize import _format_parameter
from hornresp_rounding import round_r8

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
