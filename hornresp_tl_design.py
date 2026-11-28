"""Native Hornresp transmission-line sizing (MJK2006/2021 and BS2022).

Inputs use cm², grams, m/N, ohms, N/A and N*s/m. Returned segment geometry
includes the original UI's final two-decimal R8 rounds. See tl-design/HANDOFF.md.
"""
from dataclasses import dataclass
from decimal import Decimal, ROUND_HALF_UP
from math import floor, isfinite, pi, sqrt

from hornresp_design import bass_reflex_alignment
from hornresp_driver_conversion import _canonical_decimal
from hornresp_profiles import segment_volume
from hornresp_drivers import scale_driver_parameters
from hornresp_radiation import piston_radiation_impedance
from hornresp_rounding import round_r8


_LENGTH_EXPANDING = (
    (168.0, 134.4, 112.0, 96.0, 84.0, 74.7, 67.2, 61.1, 56.0, 51.7, 48.0),
    (192.1, 153.7, 128.1, 109.8, 96.1, 85.4, 76.8, 69.9, 64.0, 59.1, 54.9),
    (205.7, 164.6, 137.1, 117.5, 102.9, 91.4, 82.3, 74.8, 68.6, 63.3, 58.8),
    (221.4, 177.1, 147.6, 126.5, 110.7, 98.4, 88.6, 80.5, 73.8, 68.1, 63.3),
    (238.8, 191.0, 159.2, 136.5, 119.4, 106.1, 95.5, 86.8, 79.6, 73.5, 68.2),
)

_LENGTH_TAPERING = (
    (103.4, 82.7, 68.9, 59.1, 51.7, 46.0, 41.4, 37.6, 34.5, 31.8, 29.5),
    (119.9, 95.9, 79.9, 68.5, 60.0, 53.3, 48.0, 43.6, 40.0, 36.9, 34.3),
    (133.5, 106.8, 89.0, 76.3, 66.8, 59.3, 53.4, 48.5, 44.5, 41.1, 38.1),
    (145.5, 116.4, 97.0, 83.1, 72.8, 64.7, 58.2, 52.9, 48.5, 44.8, 41.6),
    (168.0, 134.4, 112.0, 96.0, 84.0, 74.7, 67.2, 61.1, 56.0, 51.7, 48.0),
)

_AREA_EXPANDING = (
    (19.429, 24.286, 29.144, 34.001, 38.858, 43.715, 48.573, 53.43, 58.287, 63.144, 68.002),
    (14.025, 17.531, 21.038, 24.544, 28.05, 31.556, 35.063, 38.569, 42.075, 45.581, 49.088),
    (11.059, 13.824, 16.589, 19.353, 22.118, 24.883, 27.648, 30.412, 33.177, 35.942, 38.707),
    (7.766, 9.708, 11.649, 13.591, 15.532, 17.474, 19.415, 21.357, 23.298, 25.24, 27.181),
    (4.392, 5.49, 6.588, 7.686, 8.784, 9.882, 10.98, 12.078, 13.176, 14.274, 15.372),
)

_AREA_TAPERING = (
    (36.482, 45.603, 54.723, 63.844, 72.964, 82.085, 91.205, 100.326, 109.446, 118.567, 127.687),
    (31.494, 39.368, 47.241, 55.115, 62.988, 70.862, 78.735, 86.609, 94.482, 102.356, 110.229),
    (27.82, 34.775, 41.73, 48.685, 55.64, 62.595, 69.55, 76.505, 83.46, 90.415, 97.37),
    (24.794, 30.993, 37.191, 43.39, 49.588, 55.787, 61.985, 68.184, 74.382, 80.581, 86.779),
    (19.429, 24.286, 29.144, 34.001, 38.858, 43.715, 48.573, 53.43, 58.287, 63.144, 68.002),
)


class TransmissionLineDesignError(ValueError):
    """The original core's result guard, preserving its native error code."""
    def __init__(self, code):
        self.code = code
        messages = {
            1: 'MJK2006 requires air-loaded Fs between20 and70Hz',
            2: 'MJK2006 requires air-loaded Qts between.2 and.7',
            3: 'MJK2021A requires air-loaded Qts between.2 and.7',
            4: 'MJK2021B requires air-loaded Qts between.1 and.5600000000000001',
            5: 'MJK2021C requires air-loaded Qts between.25 and.7',
            6: 'Native TL sizing limit exceeded (frequency, area or length)',
        }
        super().__init__(messages[code])


@dataclass(frozen=True)
class TransmissionLineDesign:
    throat_area_cm2: float
    driver_junction_area_cm2: float
    mouth_area_cm2: float
    first_length_cm: float
    second_length_cm: float
    resonance_hz: float
    vas_litres: float
    qts: float
    native_geometry: tuple[float, float, float, float, float]

    @property
    def segments(self):
        from hornresp_topologies import NativeHornSegment
        return (NativeHornSegment('Par',self.throat_area_cm2,self.driver_junction_area_cm2,self.first_length_cm),
                NativeHornSegment('Par',self.driver_junction_area_cm2,self.mouth_area_cm2,self.second_length_cm))

    @property
    def topology(self):
        return 'OD'

    @property
    def volume_litres(self):
        # Original formats each Par segment to0.000, adds, then formats the sum.
        first = _volume_display(segment_volume('Par',self.throat_area_cm2,
            self.driver_junction_area_cm2,self.first_length_cm))
        second = _volume_display(segment_volume('Par',self.driver_junction_area_cm2,
            self.mouth_area_cm2,self.second_length_cm))
        return _volume_display(first+second)

    @property
    def total_length_cm(self):
        return self.first_length_cm + self.second_length_cm


def _volume_display(value):
    if value == 0:
        return 0.0
    rounded = float(_canonical_decimal(abs(value)).quantize(Decimal('.001'),rounding=ROUND_HALF_UP))
    return -rounded if value < 0 and rounded else rounded


def _interpolate(value, xs, ys):
    index = next((i for i, x in enumerate(xs) if value < x), len(xs)-1)
    index = max(1, index)
    return ((ys[index]-ys[index-1]) / (xs[index]-xs[index-1])) * (value-xs[index-1]) + ys[index-1]


def _mjk2006_table(frequency, ratio, expansion, table):
    ys = (1,2,3,5,10) if expansion else (1/10,1/5,1/3,1/2,1.0)
    value = ratio if expansion else 1/ratio
    # Original interpolates frequency separately in adjacent ratio rows first.
    rows = [_interpolate(frequency, range(20,71,5), row) for row in table]
    return _interpolate(value, ys, rows)


def _taper_factor(ratio, expansion, expanding, tapering):
    return _interpolate(ratio if expansion else 1/ratio,
                        (1,2,3,5,10) if expansion else (1/10,1/5,1/3,1/2,1.0),
                        expanding if expansion else tapering)


def prepare_tl_taper_ratio(value):
    """0xd7b130: numeric taper entry uses rtcRound(0), then clamps1..10."""
    if not isfinite(value):
        raise ValueError('Taper ratio must be finite')
    return int(min(10, max(1, round_r8(value))))


def prepare_tl_order(value):
    """0xd7b130: BS user order uses rtcRound(0), then clamps1..5."""
    if not isfinite(value):
        raise ValueError('Order must be finite')
    return int(min(5, max(1, round_r8(value))))


def design_transmission_line(sd_cm2, mmd_grams, cms_m_per_n, re_ohm, bl_tm, rms_ns_per_m, *,
                              method='MJK2021A', taper_ratio=1, expansion=False, order=1,
                              fixed_area_series=1, fixed_area_parallel=1,
                              area_series=1, area_parallel=1,
                              sound_speed_cm_s=34400, density_g_cm3=.001205):
    """0x116e610 then0xe5afe0: native sizing and returned two-segment geometry.

    MJK2021A/B/C use the recovered QL15 BB4/QB3/C4 tables. MJK2006 uses its
    empirical frequency/taper and Qts tables. BS2022 uses its native order1..5.
    Taper/order numeric preparation includes the original integer rounding and
    clamp. Counts match the two already-recovered parameter-scaling stages.
    This routine independently solves the original air-loaded resonance using
    one half-space piston load; it does not substitute a textbook Fs conversion.
    """
    if method not in ('MJK2021A','MJK2021B','MJK2021C','MJK2006','BS2022'):
        raise ValueError('Unknown native transmission-line sizing method')
    if not all(isfinite(v) and v > 0 for v in
               (sd_cm2,mmd_grams,cms_m_per_n,re_ohm,bl_tm,rms_ns_per_m,
                sound_speed_cm_s,density_g_cm3)):
        raise ValueError('TL driver and air parameters must be positive and finite')
    if not isinstance(expansion,bool):
        raise ValueError('Expansion must be a boolean')
    ratio, user_order = prepare_tl_taper_ratio(taper_ratio), prepare_tl_order(order)
    sd,mass,cms,re,bl,rms,_ = scale_driver_parameters(
        1e-4*sd_cm2,1e-3*mmd_grams,cms_m_per_n,re_ohm,bl_tm,rms_ns_per_m,0,
        fixed_area_series,fixed_area_parallel,area_series,area_parallel)
    c, rho = sound_speed_cm_s/100, density_g_cm3*1000
    lower, upper = 0.0, 1 / ((pi+pi) * sqrt(cms*mass))
    if upper > 1e7:
        raise TransmissionLineDesignError(6)
    while True:
        frequency = (upper + lower) / 2
        omega = frequency * (pi+pi)
        radiation = piston_radiation_impedance(sd,2,omega/c,sound_speed_cm_s,density_g_cm3)
        normalized_reactance = radiation.imag * (sd/(sound_speed_cm_s*density_g_cm3))
        air_mass = sd * (c * (rho * normalized_reactance)) / omega
        if mass + air_mass - 1 / (cms * omega**2) < 0:
            lower = frequency
        else:
            upper = frequency
        if abs(upper-lower) < .00001:
            break
    if 10 * floor(frequency/1.125) > 99999:
        raise TransmissionLineDesignError(6)
    vas = ((c**2 * rho) * sd**2) * cms * 1000
    qes = (re/bl**2) * (1/(cms*(frequency*(pi+pi))))
    qms = 1 / (rms*(cms*(frequency*(pi+pi))))
    qts = (qms*qes) / (qms+qes)
    if method == 'MJK2006':
        if not 20 <= frequency <= 70:
            raise TransmissionLineDesignError(1)
        if not .2 <= qts <= .7:
            raise TransmissionLineDesignError(2)
    elif method.startswith('MJK2021'):
        index = ('MJK2021A','MJK2021B','MJK2021C').index(method)
        lo,hi = ((.2,.7),(.1,.5600000000000001),(.25,.7))[index]
        if not lo <= qts <= hi:
            raise TransmissionLineDesignError(3+index)
    if method == 'BS2022':
        native_order = user_order + 5
        multiplier = (1,1.3,1.6,1.7,1.8)[user_order-1]
        offset = (.341,.335,.331,.332,.333)[user_order-1]
        volume = vas * (20 * qts**3.3)
        tuning = frequency * (vas/volume)**.31
        resonance_order = tuning * native_order
        lower = 0.0
        initial_area = (1000*volume)**(2/3)
        upper = (8/(pi*3)) * sqrt(initial_area/pi)
        while True:
            correction = (upper + lower) / 2
            length = (sound_speed_cm_s*6) / (resonance_order*4) - correction
            average = (volume*1000) / length
            throat = round_r8(multiplier * average,2)
            mouth = throat if user_order == 1 else round_r8(average*2-throat,2)
            new_correction = (8/(pi*3)) * sqrt(mouth/pi)
            if new_correction > correction:
                lower = correction
            else:
                upper = correction
            if abs(upper-lower) < .00001:
                break
    elif method == 'MJK2006':
        empirical_length = _mjk2006_table(frequency,ratio,expansion,
            _LENGTH_EXPANDING if expansion else _LENGTH_TAPERING)*2.54
        empirical_area = _mjk2006_table(frequency,ratio,expansion,
            _AREA_EXPANDING if expansion else _AREA_TAPERING)
        qts_factor = _interpolate(qts,(.2,.3,.4,.5,.6,.7),
                                  (0.1858,0.1313,0.095,0.0788,0.0688,0.0625))
        offset = _taper_factor(ratio,expansion,(.349,.365,.377,.393,.416),
                               (.336,.336,.336,.339,.349))
        area_ratio = ratio if expansion else 1/ratio
        throat = round_r8(re * (qts_factor * (empirical_area * (sd**2 *
                         (sound_speed_cm_s*density_g_cm3)))) / bl**2 * 1e5,2)
        mouth = round_r8(throat*area_ratio,2)
        length = round_r8(empirical_length - .6*sqrt(mouth/pi),2)
    else:
        alignment = bass_reflex_alignment(qts,('BB4','QB3','C4')[index],transmission_line=True)
        length_factor = _taper_factor(ratio,expansion,(1,1.14,1.22,1.32,1.42),
                                      (.62,.71,.8,.87,1))
        offset = _taper_factor(ratio,expansion,(.349,.365,.377,.393,.416),
                               (.336,.336,.336,.339,.349))
        tuning = frequency * alignment.tuning_ratio
        length = (sound_speed_cm_s*length_factor) / (tuning*4)
        area_ratio = ratio if expansion else 1/ratio
        throat = round_r8((vas/alignment.compliance_ratio) *
                          (1/(length*((area_ratio+1)*.5))) * 1000,2)
        mouth = round_r8(throat*area_ratio,2)
    first = round_r8(length*offset,1)
    second = length-first
    junction = throat + first * ((mouth-throat)/length)
    raw = (throat,junction,mouth,first,second)
    if throat > 99999.99000000001 or length > 3200:
        raise TransmissionLineDesignError(6)
    return TransmissionLineDesign(*(round_r8(v,2) for v in raw),frequency,vas,qts,raw)
