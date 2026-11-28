"""Detail rows for the Hornresp 60.60 Acoustical Power Sample dialog."""
from collections.abc import Iterator
from dataclasses import dataclass

from hornresp_derived import PowerReport
from hornresp_resize import _format_parameter
from hornresp_rounding import round_r8


_LIMITS = (
    'LIMITED BY AMPLIFIER OUTPUT POWER',
    'LIMITED BY AMPLIFIER OUTPUT VOLTAGE',
    'LIMITED BY AMPLIFIER OUTPUT CURRENT',
    'LIMITED BY DRIVER INPUT POWER',
    'LIMITED BY DIAPHRAGM DISPLACEMENT',
)


@dataclass(frozen=True)
class MaximumOutputSample:
    """Maximum SPL and enabled constraint rows, rounded as displayed."""

    spl_db: float
    limit_label: str
    amplifier_output_power_w: float | None
    amplifier_output_voltage_v: float | None
    amplifier_output_current_a: float | None
    driver_input_power_w: float | None
    diaphragm_displacement_mm: float | None


@dataclass(frozen=True)
class PowerSampleReport:
    frequency_hz: float
    spl_db: float
    power: PowerReport
    thermal_compression_db: float | None = None
    maximum: MaximumOutputSample | None = None


def _thermal_compression(reference_spl_db, heated_spl_db):
    return _format_parameter(round_r8(reference_spl_db, 4) - round_r8(heated_spl_db, 4), 4)


def power_sample_report(response, *, drive_limits=None, reference_response=None):
    """Read the selected Power sample row from a solved point (0xCC2A40).

    Supply the same DriveLimits used for the point in maximum-output mode.
    In thermal mode, supply the unheated solve as the reference response.
    """
    if response.power_report is None:
        raise ValueError('The response must include an acoustical power report')
    maximum = compression = None
    main = response.main_driver
    spl_db = _format_parameter(response.spl, 4)
    if main.limiting_constraint is not None:
        from hornresp_drivers import DriveLimits

        if not isinstance(drive_limits, DriveLimits):
            raise ValueError('Supply the enabled DriveLimits from the maximum output solve')
        if reference_response is not None:
            raise ValueError('Thermal compression and maximum output are separate report modes')
        number = main.limiting_constraint
        rows = tuple(_format_parameter(limit if number == index else calculated, 4)
                     if limit is not None else None
                     for index, (limit, calculated) in enumerate((
                         (drive_limits.input_power, main.electrical_power),
                         (drive_limits.terminal_voltage, main.terminal_voltage_magnitude),
                         (drive_limits.source_current, abs(main.system_current)),
                         (drive_limits.driver_power, response.power_report.driver_input_w),
                         (drive_limits.peak_displacement_mm, main.peak_displacement_mm),
                     ), 1))
        maximum = MaximumOutputSample(spl_db, _LIMITS[number - 1], *rows)
    elif drive_limits is not None:
        raise ValueError('DriveLimits require a maximum output response')
    elif reference_response is not None:
        if reference_response.frequency_hz != response.frequency_hz:
            raise ValueError('The reference solve must use the same sample frequency')
        compression = _thermal_compression(reference_response.spl, response.spl)
        spl_db = _format_parameter(round_r8(response.spl, 4), 4)
    return PowerSampleReport(response.frequency_hz, spl_db, response.power_report, compression, maximum)


def calculate_power_sample(frequency_hz, segments, driver, **options):
    """Recalculate an exact Acoustical Power Sample frequency with native options."""
    from hornresp import calculate_horn

    if isinstance(segments, Iterator):
        segments = tuple(segments)
    point = calculate_horn(frequency_hz, segments, driver, **options)
    reference = None
    if options.get('temperature_c') is not None:
        reference = calculate_horn(frequency_hz, segments, driver, **{**options, 'temperature_c': 20})
    return power_sample_report(point, drive_limits=options.get('drive_limits'), reference_response=reference)
