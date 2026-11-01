"""Recovered frmCalcDriver E-M/T-S arithmetic and qualified numeric formatting.

The *_numeric boundaries retain explicitly prepared Cms/pre-round qualities.
The complete numeric-field APIs restore scientific Cms preparation and native
decimal rounds, with Qts calculated from already-rounded quality factors.
"""
from dataclasses import dataclass
from decimal import Decimal, localcontext, ROUND_HALF_EVEN, ROUND_HALF_UP
from math import frexp, isfinite, pi, sqrt

from hornresp_radiation import piston_radiation_impedance
from hornresp_math import _extended
from hornresp_rounding import round_r8


@dataclass(frozen=True)
class ElectromechanicalConversion:
    raw_cms_m_per_n: float
    prepared_cms_m_per_n: float
    mmd_grams: float
    bl_tm: float
    rms_ns_per_m: float


@dataclass(frozen=True)
class ThieleSmallConversion:
    fs_hz: float
    vas_litres: float
    qes_before_rounding: float
    qms_before_rounding: float


@dataclass(frozen=True)
class ElectromechanicalParameters:
    sd_cm2: float
    re_ohm: float
    bl_tm: float
    cms_m_per_n: float
    rms_ns_per_m: float
    mmd_grams: float
    cms_scientific: str


@dataclass(frozen=True)
class ThieleSmallParameters:
    sd_cm2: float
    re_ohm: float
    fs_hz: float
    vas_litres: float
    qes: float
    qms: float
    qts: float
    mms_grams: float


def _canonical_decimal(value):
    """oa2k VarBstrFromR8: packed BCD and15 significant digits, positive R8."""
    if not isfinite(value) or value <= 0:
        raise ValueError('Compliance must be positive and finite')
    with localcontext() as context:
        context.prec = 100
        # Original binary-exponent estimate scales to an18-digit packed BCD.
        exponent = ((frexp(value)[1] - 1 - 57) * 0x4d10 + 0xffff) >> 16
        scale, power, packed = -exponent, 1, Decimal(value)
        while scale:
            digit = abs(scale) & 15
            if digit:
                coefficient = _extended(Decimal(10) ** (digit * power * (1 if scale > 0 else -1)))
                packed = _extended(packed * coefficient)
            scale = (1 if scale > 0 else -1) * (abs(scale) >> 4)
            power *= 16
        packed = packed.to_integral_value(rounding=ROUND_HALF_EVEN) * Decimal(10) ** exponent
        return packed.quantize(Decimal(1).scaleb(packed.adjusted() - 14), rounding=ROUND_HALF_UP)


def _scientific_compliance(value):
    """Original15-digit conversion followed by literal0.00E+00 formatting."""
    canonical = _canonical_decimal(value)
    with localcontext() as context:
        context.prec = 100
        rounded = canonical.quantize(Decimal(1).scaleb(canonical.adjusted() - 2), rounding=ROUND_HALF_UP)
        mantissa, exponent_text = format(rounded, '.2E').split('E')
        return f'{mantissa}E{int(exponent_text):+03d}', float(rounded)


def thiele_small_to_electromechanical(sd_cm2, re_ohm, fs_hz, vas_litres, qes, qms,
        *, sound_speed_cm_s=34400.0, density_g_cm3=.001205):
    """Original six E-M output fields, including intermediate scientific Cms.

    Scientific preparation follows the qualified OLEAUT2.40.4531.0 numeric
    formatter; enUS/deDE numeric locale data produce the same prepared number.
    Cms text is returned with a decimal point; other fields use native R8round.
    """
    if not all(isfinite(x) and x > 0 for x in (sd_cm2, re_ohm, fs_hz, vas_litres,
            qes, qms, sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Conversion inputs must be positive and finite')
    raw = (vas_litres * 1e6) / ((density_g_cm3 * sound_speed_cm_s**2) * sd_cm2**2)
    text, cms = _scientific_compliance(raw)
    if not 9.99e-99 <= cms <= 9.99e99:
        raise ValueError('Formatted compliance is outside the native calculator range')
    values = thiele_small_to_electromechanical_numeric(sd_cm2, re_ohm, fs_hz,
        vas_litres, qes, qms, prepared_cms_m_per_n=cms,
        sound_speed_cm_s=sound_speed_cm_s, density_g_cm3=density_g_cm3)
    mmd, bl, rms = (round_r8(value, 2) for value in
                    (values.mmd_grams, values.bl_tm, values.rms_ns_per_m))
    if not all(.01 <= value <= 99999.99000000001 for value in (mmd, bl, rms)):
        raise ValueError('Rounded E-M output is outside the native calculator range')
    return ElectromechanicalParameters(round_r8(sd_cm2, 2), round_r8(re_ohm, 2),
                                       bl, cms, rms, mmd, text)


def electromechanical_to_thiele_small(sd_cm2, re_ohm, bl_tm, cms_m_per_n,
        rms_ns_per_m, mmd_grams, *, sound_speed_cm_s=34400.0, density_g_cm3=.001205):
    """Original T-S numeric output array, after the native decimal rounds.

    Qts uses already-rounded Qes/Qms. The final auxiliary Mms array field is
    recomputed from the rounded Fs and input Cms, and is itself unrounded.
    """
    values = electromechanical_to_thiele_small_numeric(sd_cm2, re_ohm, bl_tm,
        cms_m_per_n, rms_ns_per_m, mmd_grams, sound_speed_cm_s=sound_speed_cm_s,
        density_g_cm3=density_g_cm3)
    sd, re, fs = (round_r8(value, 2) for value in
                  ((sd_cm2 * 1e-4) * 1e4, re_ohm, values.fs_hz))
    vas = round_r8(values.vas_litres, 3)
    qes, qms = (round_r8(value, 3) for value in
                (values.qes_before_rounding, values.qms_before_rounding))
    if qes + qms == 0:
        raise ValueError('Rounded quality factors have a zero sum')
    qts = round_r8((qes * qms) / (qes + qms), 3)
    if not all(.01 <= value <= 99999.99 for value in (sd, re, fs, qes, qms, qts)) or not .001 <= vas <= 9999.999:
        raise ValueError('Rounded T-S output is outside the native calculator range')
    mms = (1 / (cms_m_per_n * ((2 * pi) * fs)**2)) * 1000
    return ThieleSmallParameters(sd, re, fs, vas, qes, qms, qts, mms)


def thiele_small_to_electromechanical_numeric(sd_cm2, re_ohm, fs_hz, vas_litres,
        qes, qms, *, prepared_cms_m_per_n, sound_speed_cm_s=34400.0,
        density_g_cm3=.001205):
    """0x5CFDA0 through numeric outputs, with supplied formatted Cms.

    The original scientific formatter changes raw Cms before subsequent
    calculations. This API requires that prepared number explicitly and
    returns Mmd/Bl/Rms before their two-decimal display rounding.
    """
    if not all(isfinite(x) and x > 0 for x in (sd_cm2, re_ohm, fs_hz, vas_litres,
            qes, qms, prepared_cms_m_per_n, sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Conversion inputs must be positive and finite')
    raw_cms = (vas_litres * 1e6) / ((density_g_cm3 * sound_speed_cm_s**2) * sd_cm2**2)
    omega = (2 * pi) * fs_hz
    radiation = piston_radiation_impedance(sd_cm2, 2, omega / sound_speed_cm_s,
                                          sound_speed_cm_s, density_g_cm3)
    air_mass = (sd_cm2**2 * radiation.imag) / omega
    total_mass = 1 / ((omega**2 * prepared_cms_m_per_n) * 1e-3)
    mmd = total_mass - air_mass
    if mmd <= 0:
        raise ValueError('Prepared compliance yields nonpositive diaphragm mass')
    bl = sqrt(re_ohm / ((omega * prepared_cms_m_per_n) * qes))
    rms = 1 / ((omega * prepared_cms_m_per_n) * qms)
    return ElectromechanicalConversion(raw_cms, prepared_cms_m_per_n, mmd, bl, rms)


def electromechanical_to_thiele_small_numeric(sd_cm2, re_ohm, bl_tm, cms_m_per_n,
        rms_ns_per_m, mmd_grams, *, sound_speed_cm_s=34400.0, density_g_cm3=.001205):
    """0x5D1130 resonance search and outputs before Qes/Qms decimal rounding.

    Fs is the last tested midpoint, not a new midpoint after convergence.
    Native display bounds, formatted outputs and Qts remain outside this API.
    """
    if not all(isfinite(x) and x > 0 for x in (sd_cm2, re_ohm, bl_tm, cms_m_per_n,
            rms_ns_per_m, mmd_grams, sound_speed_cm_s, density_g_cm3)):
        raise ValueError('Conversion inputs must be positive and finite')
    area, mass = sd_cm2 * 1e-4, mmd_grams * 1e-3
    speed, density = sound_speed_cm_s / 100, density_g_cm3 * 1000
    lower, upper = 0.0, 1 / ((2 * pi) * sqrt(cms_m_per_n * mass))
    for _ in range(128):
        frequency = (upper + lower) / 2
        omega = (2 * pi) * frequency
        radiation = piston_radiation_impedance(area, 2, omega / speed,
                                              sound_speed_cm_s, density_g_cm3)
        normalized_reactance = radiation.imag * (area / (sound_speed_cm_s * density_g_cm3))
        air_mass = (area * (speed * (density * normalized_reactance))) / omega
        total_mass = 1 / (cms_m_per_n * omega**2)
        if (mass + air_mass) - total_mass < 0:
            lower = frequency
        else:
            upper = frequency
        if abs(upper - lower) < .0001:
            break
    else:
        raise ValueError('Native resonance search did not converge')
    vas = ((density * speed**2) * area**2) * cms_m_per_n
    qes = (re_ohm / bl_tm**2) * (1 / (omega * cms_m_per_n))
    qms = 1 / ((omega * cms_m_per_n) * rms_ns_per_m)
    return ThieleSmallConversion(frequency, vas * 1000, qes, qms)
