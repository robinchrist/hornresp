"""Recovered Hornresp design arithmetic; native units and caller guards are explicit."""
from dataclasses import dataclass
from math import exp, isfinite, log, pi, sqrt

from hornresp_rounding import round_r8


@dataclass(frozen=True)
class AlignmentFactors:
    tuning_ratio: float
    compliance_ratio: float
    leakage_q: float


# Original 0x117adc0: Qts, Fb/Fs, Vas/Vb.
_BB4 = (
    (0.2, 1, 5.898),
    (0.21, 1, 5.3339),
    (0.22, 1, 4.8457),
    (0.23, 1, 4.4204),
    (0.24, 1, 4.0478),
    (0.25, 1, 3.7114),
    (0.26, 1, 3.4286),
    (0.27, 1, 3.1699),
    (0.28, 1, 2.9388),
    (0.29, 1, 2.7315),
    (0.3, 1, 2.5448),
    (0.31, 1, 2.3761),
    (0.32, 1, 2.2233),
    (0.33, 1, 2.0843),
    (0.34, 1, 1.9576),
    (0.35, 1, 1.8419),
    (0.36, 1, 1.7357),
    (0.37, 1, 1.6392),
    (0.38, 1, 1.5484),
    (0.39, 1, 1.4656),
    (0.4, 1, 1.389),
    (0.41, 1, 1.3181),
    (0.42, 1, 1.2523),
    (0.43, 1, 1.1911),
    (0.44, 1, 1.1341),
    (0.45, 1, 1.0809),
    (0.46, 1, 1.0313),
    (0.47, 1, 0.9849),
    (0.48, 1, 0.9414),
    (0.49, 1, 0.9006),
    (0.5, 1, 0.8622),
    (0.51, 1, 0.8262),
    (0.52, 1, 0.7923),
    (0.53, 1, 0.7603),
    (0.54, 1, 0.7302),
    (0.55, 1, 0.7017),
    (0.56, 1, 0.6747),
    (0.57, 1, 0.6493),
    (0.58, 1, 0.6251),
    (0.59, 1, 0.6022),
    (0.6, 1, 0.5805),
    (0.61, 1, 0.5599),
    (0.62, 1, 0.5403),
    (0.63, 1, 0.5216),
    (0.64, 1, 0.5038),
    (0.65, 1, 0.4869),
    (0.66, 1, 0.4708),
    (0.67, 1, 0.4554),
    (0.68, 1, 0.4407),
    (0.69, 1, 0.4267),
    (0.7, 1, 0.4133),
)

# Original 0x117ca80: Qts, Fb/Fs, Vas/Vb.
_QB3 = (
    (0.1, 3.8416, 34.3925),
    (0.11, 3.4947, 28.2341),
    (0.12, 3.2058, 23.5499),
    (0.13, 2.9615, 19.9046),
    (0.14, 2.7525, 17.015),
    (0.15, 2.5712, 14.6784),
    (0.16, 2.4129, 12.7685),
    (0.17, 2.2743, 11.1855),
    (0.18, 2.1495, 9.8589),
    (0.19, 2.0388, 8.7361),
    (0.2, 1.9393, 7.7775),
    (0.21, 1.8494, 6.9524),
    (0.22, 1.7678, 6.2372),
    (0.23, 1.6935, 5.6132),
    (0.24, 1.6254, 5.0655),
    (0.25, 1.5629, 4.5822),
    (0.26, 1.5054, 4.1535),
    (0.27, 1.4522, 3.7714),
    (0.28, 1.4029, 3.4295),
    (0.29, 1.3571, 3.1223),
    (0.3, 1.3145, 2.8421),
    (0.31, 1.2748, 2.5944),
    (0.32, 1.2376, 2.3667),
    (0.33, 1.2028, 2.1594),
    (0.34, 1.1702, 1.9699),
    (0.35, 1.1395, 1.7964),
    (0.36, 1.1106, 1.6371),
    (0.37, 1.0834, 1.4905),
    (0.38, 1.0578, 1.3552),
    (0.39, 1.0335, 1.23),
    (0.4, 1.0106, 1.1141),
    (0.41, 0.9889, 1.0065),
    (0.42, 0.9683, 0.9064),
    (0.43, 0.9488, 0.8131),
    (0.44, 0.9303, 0.726),
    (0.45, 0.9128, 0.6445),
    (0.46, 0.8961, 0.5682),
    (0.47, 0.8802, 0.4966),
    (0.48, 0.8651, 0.4294),
    (0.49, 0.8507, 0.3661),
    (0.5, 0.837, 0.3065),
    (0.51, 0.824, 0.2503),
    (0.52, 0.8116, 0.1971),
    (0.53, 0.7998, 0.1468),
    (0.54, 0.7886, 0.0992),
    (0.55, 0.7779, 0.054),
    (0.56, 0.7677, 0.0111),
)

# Original 0x117e720: Qts, Fb/Fs, Vas/Vb.
_C4 = (
    (0.25, 1.0338, 3.8961),
    (0.26, 1.0534, 3.6755),
    (0.27, 1.0703, 3.4551),
    (0.28, 1.0842, 3.236),
    (0.29, 1.0951, 3.0193),
    (0.3, 1.1028, 2.8062),
    (0.31, 1.1073, 2.5977),
    (0.32, 1.1086, 2.3952),
    (0.33, 1.1065, 2.1997),
    (0.34, 1.1012, 2.0125),
    (0.35, 1.0926, 1.8347),
    (0.36, 1.081, 1.6672),
    (0.37, 1.0667, 1.5109),
    (0.38, 1.0498, 1.3665),
    (0.39, 1.0309, 1.2343),
    (0.4, 1.0103, 1.1146),
    (0.41, 0.9886, 1.007),
    (0.42, 0.9662, 0.9113),
    (0.43, 0.9436, 0.8266),
    (0.44, 0.9212, 0.7521),
    (0.45, 0.8992, 0.6868),
    (0.46, 0.878, 0.6297),
    (0.47, 0.8578, 0.5798),
    (0.48, 0.8385, 0.5361),
    (0.49, 0.8203, 0.4978),
    (0.5, 0.8031, 0.4642),
    (0.51, 0.787, 0.4345),
    (0.52, 0.7719, 0.4083),
    (0.53, 0.7578, 0.3849),
    (0.54, 0.7445, 0.364),
    (0.55, 0.7321, 0.3453),
    (0.56, 0.7205, 0.3284),
    (0.57, 0.7096, 0.3131),
    (0.58, 0.6993, 0.2992),
    (0.59, 0.6896, 0.2865),
    (0.6, 0.6805, 0.2749),
    (0.61, 0.6719, 0.2641),
    (0.62, 0.6638, 0.2542),
    (0.63, 0.6561, 0.2449),
    (0.64, 0.6488, 0.2363),
    (0.65, 0.6418, 0.2283),
    (0.66, 0.6353, 0.2208),
    (0.67, 0.6289, 0.2136),
    (0.68, 0.6229, 0.2069),
    (0.69, 0.6171, 0.2006),
    (0.7, 0.6116, 0.1946),
)

# Original 0x1175850: Qts, Fb/Fs, Vas/Vb.
_TL_BB4 = (
    (0.2, 1, 6.0844),
    (0.21, 1, 5.5113),
    (0.22, 1, 5.0149),
    (0.23, 1, 4.5821),
    (0.24, 1, 4.2025),
    (0.25, 1, 3.8678),
    (0.26, 1, 3.5711),
    (0.27, 1, 3.307),
    (0.28, 1, 3.0708),
    (0.29, 1, 2.8588),
    (0.3, 1, 2.6678),
    (0.31, 1, 2.465),
    (0.32, 1, 2.3384),
    (0.33, 1, 2.1958),
    (0.34, 1, 2.0357),
    (0.35, 1, 1.9467),
    (0.36, 1, 1.8375),
    (0.37, 1, 1.7372),
    (0.38, 1, 1.6447),
    (0.39, 1, 1.5593),
    (0.4, 1, 1.4803),
    (0.41, 1, 1.407),
    (0.42, 1, 1.339),
    (0.43, 1, 1.2757),
    (0.44, 1, 1.2167),
    (0.45, 1, 1.1616),
    (0.46, 1, 1.1101),
    (0.47, 1, 1.0619),
    (0.48, 1, 1.0167),
    (0.49, 1, 0.9743),
    (0.5, 1, 0.9344),
    (0.51, 1, 0.8969),
    (0.52, 1, 0.8616),
    (0.53, 1, 0.8282),
    (0.54, 1, 0.7967),
    (0.55, 1, 0.767),
    (0.56, 1, 0.7388),
    (0.57, 1, 0.7121),
    (0.58, 1, 0.6868),
    (0.59, 1, 0.6628),
    (0.6, 1, 0.64),
    (0.61, 1, 0.6183),
    (0.62, 1, 0.5977),
    (0.63, 1, 0.5781),
    (0.64, 1, 0.5594),
    (0.65, 1, 0.5415),
    (0.66, 1, 0.5245),
    (0.67, 1, 0.5083),
    (0.68, 1, 0.4927),
    (0.69, 1, 0.4779),
    (0.7, 1, 0.4637),
)

# Original 0x1177510: Qts, Fb/Fs, Vas/Vb.
_TL_QB3 = (
    (0.1, 3.6841, 35.4793),
    (0.11, 3.3494, 29.1286),
    (0.12, 3.0732, 24.2984),
    (0.13, 2.8398, 20.5392),
    (0.14, 2.64, 17.5563),
    (0.15, 2.467, 15.1498),
    (0.16, 2.3158, 13.1802),
    (0.17, 2.1826, 11.5478),
    (0.18, 2.0644, 10.1797),
    (0.19, 1.9589, 9.0218),
    (0.2, 1.864, 8.0331),
    (0.21, 1.7784, 7.1822),
    (0.22, 1.7007, 6.4446),
    (0.23, 1.6299, 5.801),
    (0.24, 1.5652, 5.2361),
    (0.25, 1.5058, 4.7375),
    (0.26, 1.4512, 4.2952),
    (0.27, 1.4007, 3.9011),
    (0.28, 1.354, 3.5484),
    (0.29, 1.3106, 3.2314),
    (0.3, 1.2703, 2.9455),
    (0.31, 1.2327, 2.6867),
    (0.32, 1.1976, 2.4517),
    (0.33, 1.1648, 2.2376),
    (0.34, 1.1341, 2.042),
    (0.35, 1.1052, 1.8629),
    (0.36, 1.0781, 1.6983),
    (0.37, 1.0526, 1.5468),
    (0.38, 1.0286, 1.407),
    (0.39, 1.0059, 1.2777),
    (0.4, 0.9845, 1.1579),
    (0.41, 0.9643, 1.0466),
    (0.42, 0.9452, 0.943),
    (0.43, 0.9272, 0.8464),
    (0.44, 0.9101, 0.7562),
    (0.45, 0.8939, 0.6719),
    (0.46, 0.8786, 0.5928),
    (0.47, 0.8641, 0.5185),
    (0.48, 0.8503, 0.4488),
    (0.49, 0.8373, 0.383),
    (0.5, 0.8249, 0.3211),
    (0.51, 0.8132, 0.2625),
    (0.52, 0.8021, 0.2072),
    (0.53, 0.7916, 0.1547),
    (0.54, 0.7817, 0.105),
    (0.55, 0.7723, 0.0577),
    (0.56, 0.7635, 0.0128),
)

# Original 0x11791b0: Qts, Fb/Fs, Vas/Vb.
_TL_C4 = (
    (0.25, 1.042, 4.089),
    (0.26, 1.0601, 3.85),
    (0.27, 1.0751, 3.6119),
    (0.28, 1.0871, 3.3757),
    (0.29, 1.0958, 3.1429),
    (0.3, 1.1011, 2.9147),
    (0.31, 1.1031, 2.6924),
    (0.32, 1.1016, 2.4774),
    (0.33, 1.0966, 2.2711),
    (0.34, 1.0884, 2.0748),
    (0.35, 1.0769, 1.8896),
    (0.36, 1.0626, 1.7166),
    (0.37, 1.0456, 1.5567),
    (0.38, 1.0265, 1.4101),
    (0.39, 1.0058, 1.2779),
    (0.4, 0.984, 1.1591),
    (0.41, 0.9615, 1.0535),
    (0.42, 0.939, 0.9604),
    (0.43, 0.9167, 0.8787),
    (0.44, 0.8951, 0.8074),
    (0.45, 0.8744, 0.7453),
    (0.46, 0.8547, 0.6911),
    (0.47, 0.8361, 0.6439),
    (0.48, 0.8187, 0.6027),
    (0.49, 0.8025, 0.5666),
    (0.5, 0.7873, 0.5348),
    (0.51, 0.7732, 0.5068),
    (0.52, 0.7601, 0.482),
    (0.53, 0.7479, 0.4599),
    (0.54, 0.7366, 0.4402),
    (0.55, 0.726, 0.4225),
    (0.56, 0.7162, 0.4065),
    (0.57, 0.707, 0.3921),
    (0.58, 0.6984, 0.3789),
    (0.59, 0.6903, 0.367),
    (0.6, 0.6828, 0.356),
    (0.61, 0.6757, 0.3459),
    (0.62, 0.669, 0.3366),
    (0.63, 0.6627, 0.3281),
    (0.64, 0.6567, 0.3201),
    (0.65, 0.6511, 0.3127),
    (0.66, 0.6458, 0.3058),
    (0.67, 0.6408, 0.2994),
    (0.68, 0.636, 0.2933),
    (0.69, 0.6314, 0.2876),
    (0.7, 0.6271, 0.2823),
)


def bass_reflex_alignment(qts, alignment='BB4', *, transmission_line=False):
    """Original dimensionless alignment factors, after dispatcher guards.

    B4 includes native one-decimal
    Ql preparation. BB4/QB3/C4 interpolate original tables; transmission-line
    callers use their separate tables and do not support B4 here.
    """
    ranges={'B4':(.39,.47),'BB4':(.2,.7),'QB3':(.1,.5600000000000001),'C4':(.25,.7)}
    if not isfinite(qts) or qts <= 0:
        raise ValueError('Qts must be positive and finite')
    if alignment not in ranges or transmission_line and alignment == 'B4':
        raise ValueError('Unknown native alignment for this design tool')
    lower,upper=ranges[alignment]
    if not lower <= qts <= upper:
        raise ValueError(f'{alignment} requires Qts between {lower} and {upper}')
    if alignment == 'B4':
        root=sqrt(2.0)
        factor=sqrt(2 * (root + 2))
        leakage=round_r8(1 / (factor - 1 / qts), 1)
        return AlignmentFactors(1.0, root - 1 / (qts * leakage), leakage)
    table={'BB4':_TL_BB4 if transmission_line else _BB4,
           'QB3':_TL_QB3 if transmission_line else _QB3,
           'C4':_TL_C4 if transmission_line else _C4}[alignment]
    leakage=15.0 if transmission_line else 7.0
    # Original strict comparison selects the next row at an exact knot.
    index=next((i for i,row in enumerate(table) if qts < row[0]),len(table)-1)
    left,right=table[max(0,index-1)],table[index]
    if left[0] == right[0]:
        return AlignmentFactors(left[1],left[2],leakage)
    tuning=((right[1]-left[1]) / (right[0]-left[0])) * (qts-left[0]) + left[1]
    compliance=((right[2]-left[2]) / (right[0]-left[0])) * (qts-left[0]) + left[2]
    return AlignmentFactors(tuning,compliance,leakage)


def hypex_area_at(throat_area_cm2, mouth_area_cm2, length_cm, position_cm, parameter):
    """Original frmHypex 0x729FE0 area for an expanding section.

    Areas and distances have the same units as the frmHypex drawing object.
    The original conical sentinel is binary64 99999.99 (0x1.869ffd70a3d71p+16).
    """
    if not all(isfinite(x) for x in (throat_area_cm2,mouth_area_cm2,length_cm,position_cm,parameter)):
        raise ValueError('Hypex geometry must be finite')
    if throat_area_cm2 <= 0 or mouth_area_cm2 < throat_area_cm2 or length_cm <= 0 or not 0 <= position_cm <= length_cm or parameter < 0:
        raise ValueError('Hypex requires positive length, expanding areas, nonnegative T and a position within the segment')
    return _hypex_area_at(throat_area_cm2, mouth_area_cm2, length_cm, position_cm, parameter)


def _hypex_area_at(throat_area_cm2, mouth_area_cm2, length_cm, position_cm, parameter):
    """Original area calculation for geometry already checked by the caller."""
    start=sqrt(throat_area_cm2 / pi)
    finish=sqrt(mouth_area_cm2 / pi)
    if parameter == 99999.99:
        radius=((finish-start) * position_cm) / length_cm + start
        return pi * radius**2
    plus=parameter + 1
    minus=1 - parameter
    linear=-sqrt((mouth_area_cm2 * 4) / throat_area_cm2)
    discriminant=linear**2 - (4 * plus) * minus
    if discriminant < 0:
        raise ValueError("The areas and T do not form a real Hypex curve")
    rate=log((sqrt(discriminant) + -linear) / (2 * plus)) / length_cm
    positive=exp(position_cm * rate)
    negative=exp(position_cm * -rate)
    return (throat_area_cm2 / 4) * (positive * plus + negative * minus)**2


@dataclass(frozen=True)
class ClosedBoxDesign:
    volume_litres: float
    depth_cm: float

    @property
    def area_cm2(self):
        return (self.volume_litres * 1000) / self.depth_cm


def design_closed_box(sd_cm2, vas_litres, qes, qts, *, alignment='D'):
    """Original 0x1180D30 closed-box dimensions from prepared driver T/S.

    D uses Qtc=1/sqrt(2) and Qts; L uses the Leach electrical-quality target
    with Ql=7.5. Native two-decimal Vb rounding precedes depth selection.
    Driver-count, acoustic air-mass and thermal preparation precede this core.
    """
    from math import floor

    if not all(isfinite(x) and x > 0 for x in (sd_cm2,vas_litres,qes,qts)):
        raise ValueError('Closed-box driver inputs must be positive and finite')
    target=1 / sqrt(2.0)
    if alignment == 'D':
        if not .1 <= qts <= .7:
            raise ValueError('Default closed-box alignment requires Qts between .1 and .7')
        ratio=(target / qts)**2 - 1
    elif alignment == 'L':
        if qes > .78:
            raise ValueError('Leach closed-box alignment requires Qes at most .78')
        effective=(7.5 * target) / (7.5 - target)
        ratio=(effective / qes)**2 - 1
    else:
        raise ValueError('Closed-box alignment must be D or L')
    volume=round_r8(vas_litres / ratio,2)
    if volume <= 0:
        raise ValueError('Native rounded box volume is nonpositive')
    cubic_cm=1000 * volume
    diameter_depth=round_r8(floor(((4 * cubic_cm) / pi)**(1 / 3) * 100) / 100,2)
    piston_depth=round_r8(floor((cubic_cm / (10000 * (sd_cm2 * 1e-4))) * 100) / 100,2)
    depth=max(.01,min(99999.99000000001,min(diameter_depth,piston_depth)))
    return ClosedBoxDesign(volume,depth)


@dataclass(frozen=True)
class ReflexPortTuning:
    frequency_hz: float
    extra_length_cm: float


def _reflex_tuning_power(frequency, sd_cm2, mmd_grams, cms, bl, re, rms, le_mh,
                         volume_litres, port_area, port_length, extra_length,
                         space_factor, depth, sound_speed, density, lossy_le=False, source_resistance=0):
    from hornresp_chambers import cylindrical_port_load, chamber_load, chamber_compliance
    from hornresp_drivers import driver_network
    from hornresp_segments import cylindrical_transfer, transform_impedance
    from hornresp_radiation import piston_radiation_impedance

    omega=(2*pi)*frequency
    front=piston_radiation_impedance(sd_cm2,space_factor,omega/sound_speed,sound_speed,density)
    port=cylindrical_port_load(frequency,port_area,port_length,space_factor,sound_speed,density,extra_length)
    if depth is None:
        rear=chamber_load(frequency,port,chamber_compliance(volume_litres,sound_speed,density))
    else:
        box_area=(volume_litres*1000)/depth
        matrix=cylindrical_transfer(box_area,depth,omega/sound_speed,density*sound_speed)
        rear=transform_impedance(matrix,port)
    return driver_network(frequency,sd_cm2,mmd_grams,cms,re,bl,rms,le_mh,
        front,rear,space_factor=space_factor,sound_speed=sound_speed,density=density,
        lossy_inductance=lossy_le,source_resistance=source_resistance).front_acoustic_power


def _reflex_tuning_estimate(volume_litres, port_area_cm2, port_length_cm,
        enclosure_depth_cm, space_factor, sound_speed_cm_s, density_g_cm3,
        extra_enabled=True):
    from math import tan
    from hornresp_chambers import cylindrical_port_load, port_end_corrections

    space_factor=4 if space_factor==0 else space_factor
    radiation_length,extra=port_end_corrections(port_area_cm2,space_factor,extra_enabled)
    corrected=(port_length_cm+radiation_length)+extra
    maximum=(sound_speed_cm_s/corrected)/4
    compliance=(1000*volume_litres)/((sound_speed_cm_s**2)*density_g_cm3)
    mass=((corrected*density_g_cm3)/port_area_cm2)
    previous=1/((2*pi)*sqrt(compliance*mass))
    for iteration in range(1,32):
        omega=(2*pi)*previous
        if enclosure_depth_cm is not None:
            area=(volume_litres*1000)/enclosure_depth_cm
            tangent=tan((omega/sound_speed_cm_s)*enclosure_depth_cm)
            if tangent == 0: tangent=1e-36
            reactance=((-density_g_cm3)*sound_speed_cm_s)/(area*tangent)
            compliance=abs(1/(reactance*omega))
        impedance=cylindrical_port_load(previous,port_area_cm2,port_length_cm,
            space_factor,sound_speed_cm_s,density_g_cm3,extra)
        mass=abs(impedance.imag/omega)
        if compliance <= 0 or mass <= 0:
            raise ValueError('Native reflex tuning estimate has no positive mass/compliance')
        resistance=0 if enclosure_depth_cm is not None else impedance.real
        squared=1/(compliance*mass)-(resistance/mass)**2
        if squared < 0:
            raise ValueError('Native reflex tuning estimate has no real solution')
        frequency=sqrt(squared)/(2*pi)
        if iteration>30 or frequency<1 or frequency>maximum:
            raise ValueError('Native reflex tuning estimate is outside its convergence bounds')
        if abs(frequency-previous)<.001:
            break
        previous=(previous+frequency)/2
    return frequency,extra,compliance


def find_reflex_port_tuning(sd_cm2, mmd_grams, cms_m_per_n, bl_tm, re_ohm,
        rms_ns_per_m, le_mh, volume_litres, port_area_cm2, port_length_cm, *,
        enclosure_depth_cm=None, space_factor=2.0, sound_speed_cm_s=34400.0,
        density_g_cm3=.001205, lossy_inductance=False, source_resistance_ohm=0):
    """Original 0x1182760 fixed-point search and 0.1-Hz power minimum scan.

    The original always includes its extra port correction here. Its fixed-
    point estimate uses the unrounded correction; the final scan uses the
    two-decimal correction. The scan minimizes front acoustic power at 2.83V,
    as at the native vent tuning dip. Optional depth selects its distributed
    enclosure branch; otherwise the enclosure is a lumped compliance.
    Driver values are already scaled for count, wiring and temperature.
    """
    positive=(sd_cm2,mmd_grams,cms_m_per_n,bl_tm,re_ohm,rms_ns_per_m,volume_litres,
              port_area_cm2,sound_speed_cm_s,density_g_cm3,space_factor)
    if not all(isfinite(x) and x>0 for x in positive) or not all(isfinite(x) and x>=0 for x in (port_length_cm,le_mh,source_resistance_ohm)):
        raise ValueError('Invalid reflex tuning driver or geometry')
    if enclosure_depth_cm is not None and (not isfinite(enclosure_depth_cm) or enclosure_depth_cm <= 0):
        raise ValueError('Distributed enclosure depth must be positive and finite')
    frequency,extra,_=_reflex_tuning_estimate(volume_litres,port_area_cm2,port_length_cm,
        enclosure_depth_cm,space_factor,sound_speed_cm_s,density_g_cm3)
    extra=round_r8(extra,2)
    start=round_r8(frequency,1)
    best_power,best_frequency=1.0,0.0
    for direction in (1,-1):
        candidate=start-.1 if direction==1 else start
        while True:
            candidate+=direction*.1
            power=_reflex_tuning_power(candidate,sd_cm2,mmd_grams,cms_m_per_n,
                bl_tm,re_ohm,rms_ns_per_m,le_mh,volume_litres,port_area_cm2,
                port_length_cm,extra,space_factor,enclosure_depth_cm,
                sound_speed_cm_s,density_g_cm3,lossy_inductance,source_resistance_ohm)
            if power>=best_power:
                break
            best_power,best_frequency=power,candidate
    return ReflexPortTuning(best_frequency,extra)


@dataclass(frozen=True)
class DesignDriverParameters:
    fs_hz: float
    vas_litres: float
    qes: float
    qms: float
    qts: float


def design_driver_parameters(sd_cm2, mmd_grams, cms_m_per_n, bl_tm, re_ohm,
        rms_ns_per_m, *, source_resistance_ohm=0, sound_speed_cm_s=34400.0,
        density_g_cm3=.001205):
    """0x9FFA60 design-driver preparation, before display rounding.

    The native resonance bisection stops at .00001 Hz and keeps its last
    midpoint. This differs from the conversion calculator's .0001-Hz search.
    Source resistance adjusts Qts through Qes only for the reflex design.
    Inputs describe the already-composed effective driver.
    """
    from hornresp_radiation import piston_radiation_impedance

    if not all(isfinite(x) and x>0 for x in (sd_cm2,mmd_grams,cms_m_per_n,
            bl_tm,re_ohm,rms_ns_per_m,sound_speed_cm_s,density_g_cm3)) or not isfinite(source_resistance_ohm) or source_resistance_ohm<0:
        raise ValueError('Design-driver inputs must be positive and finite, with nonnegative source resistance')
    area=sd_cm2*1e-4
    mass=mmd_grams*1e-3
    speed=sound_speed_cm_s/100
    density=density_g_cm3*1000
    lower=0.0
    upper=1/((pi+pi)*sqrt(cms_m_per_n*mass))
    if upper>1e7:
        raise ValueError('Native design resonance upper bound exceeds 10000000 Hz')
    while True:
        frequency=(upper+lower)/2
        omega=frequency*(pi+pi)
        radiation=piston_radiation_impedance(area,2,omega/speed,sound_speed_cm_s,density_g_cm3)
        normalized=radiation.imag*(area/(sound_speed_cm_s*density_g_cm3))
        air_mass=(area*(speed*(density*normalized)))/omega
        difference=(mass+air_mass)-1/(cms_m_per_n*omega**2)
        if difference<0: lower=frequency
        else: upper=frequency
        if abs(upper-lower)<.00001: break
    from math import floor
    if floor(frequency/1.125)*10>99999:
        raise ValueError('Native design resonance exceeds the UI frequency domain')
    vas=(((speed**2)*density)*(area**2))*cms_m_per_n
    qes=(1/(cms_m_per_n*(frequency*(pi+pi))))*(re_ohm/bl_tm**2)
    qms=1/((cms_m_per_n*(frequency*(pi+pi)))*rms_ns_per_m)
    adjusted_qes=qes*(1+source_resistance_ohm/re_ohm)
    qts=(adjusted_qes*qms)/(qms+adjusted_qes)
    return DesignDriverParameters(frequency,1000*vas,qes,qms,qts)


@dataclass(frozen=True)
class BassReflexDesign:
    volume_litres: float
    depth_cm: float
    port_area_cm2: float
    port_length_cm: float
    target_tuning_hz: float
    leakage_q: float
    driver: DesignDriverParameters

    @property
    def area_cm2(self):
        return (self.volume_litres*1000)/self.depth_cm


def design_bass_reflex(sd_cm2, mmd_grams, cms_m_per_n, bl_tm, re_ohm,
        rms_ns_per_m, le_mh, *, alignment='D', port_area_cm2=None,
        distributed_enclosure=False, space_factor=2.0, lossy_inductance=False,
        sound_speed_cm_s=34400.0, density_g_cm3=.001205, source_resistance_ohm=0):
    """Original 0x9FFA60 → 0x1180D30 reflex dimensions and port search.

    D keeps the original empirical Vb rounding before its Fb power law.
    Named alignments use the recovered tables/B4 arithmetic. Port length is
    found by the actual native outer bisection over find_reflex_port_tuning,
    rounded to two decimals and clamped to the native .1-cm minimum.
    """
    from math import floor

    driver=design_driver_parameters(sd_cm2,mmd_grams,cms_m_per_n,bl_tm,re_ohm,
        rms_ns_per_m,source_resistance_ohm=source_resistance_ohm,
        sound_speed_cm_s=sound_speed_cm_s,density_g_cm3=density_g_cm3)
    if alignment == 'D':
        volume=round_r8((20*driver.vas_litres)*driver.qts**3.3,2)
        tuning=(driver.vas_litres/volume)**.31*driver.fs_hz
        leakage=7.0
    else:
        factors=bass_reflex_alignment(driver.qts,alignment)
        volume=round_r8(driver.vas_litres/factors.compliance_ratio,2)
        tuning=factors.tuning_ratio*driver.fs_hz
        leakage=factors.leakage_q
    if volume<=0:
        raise ValueError('Native rounded box volume is nonpositive')
    cubic_cm=1000*volume
    diameter_depth=round_r8(floor(((4*cubic_cm)/pi)**(1/3)*100)/100,2)
    piston_depth=round_r8(floor((cubic_cm/(10000*(sd_cm2*1e-4)))*100)/100,2)
    depth=max(.01,min(99999.99000000001,min(diameter_depth,piston_depth)))
    area=round_r8((10000*(sd_cm2*1e-4))/4,2) if port_area_cm2 is None else port_area_cm2
    if not isfinite(area) or area<=0:
        raise ValueError('Reflex port area must be positive and finite')
    estimate=area*(sound_speed_cm_s/(tuning*(pi+pi)))**2/cubic_cm-1.463*sqrt(area/pi)
    lower,upper=0.0,2*estimate
    if upper<=0:
        raise ValueError('Native reflex port-length estimate is nonpositive')
    while True:
        length=(upper+lower)/2
        actual=find_reflex_port_tuning(sd_cm2,mmd_grams,cms_m_per_n,bl_tm,re_ohm,
            rms_ns_per_m,le_mh,volume,area,length,
            enclosure_depth_cm=depth if distributed_enclosure else None,
            space_factor=space_factor,sound_speed_cm_s=sound_speed_cm_s,
            density_g_cm3=density_g_cm3,lossy_inductance=lossy_inductance,
            source_resistance_ohm=source_resistance_ohm)
        if actual.frequency_hz<tuning: upper=length
        else: lower=length
        if abs(upper-lower)<.001: break
    length=max(.1,round_r8(length,2))
    return BassReflexDesign(volume,depth,area,length,tuning,leakage,driver)


@dataclass(frozen=True)
class ReflexLeakagePreparation:
    tuning_hz: float
    compliance_native: float
    leakage_resistance: float
    extra_length_cm: float


def leakage_resistance_from_ql(leakage_q, prepared_tuning_hz, prepared_compliance_native):
    """0xA1FAC6: Ql/(omega*C), with the native 20.1 sentinel.

    Frequency and compliance are already prepared by the applicable caller.
    No ideal alignment frequency is inferred here.
    """
    if not all(isfinite(x) and x>0 for x in
               (leakage_q,prepared_tuning_hz,prepared_compliance_native)):
        raise ValueError('Leakage Q, prepared frequency and compliance must be positive and finite')
    if leakage_q == 20.1:
        return 0.0
    return leakage_q / (prepared_compliance_native*(prepared_tuning_hz*(pi+pi)))


def prepare_reflex_leakage(volume_litres, port_area_cm2, port_length_cm, leakage_q,
        *, enclosure_depth_cm=None, space_factor=2.0, port_extra_correction=True,
        sound_speed_cm_s=34400.0, density_g_cm3=.001205):
    """Original ordinary rear-port preparation at 0xA1EFB0..0xA1FAD1.

    Uses the fixed-point estimate rounded to .1 Hz and its final prepared
    compliance. It precedes the later driver-dependent response scan. A
    distributed box updates compliance at the last iteration before rounding.
    For a different native caller with explicitly prepared frequency/compliance,
    use leakage_resistance_from_ql instead of substituting the target alignment.
    """
    if not all(isfinite(x) and x>0 for x in
            (volume_litres,port_area_cm2,leakage_q,sound_speed_cm_s,density_g_cm3)) or not isfinite(port_length_cm) or port_length_cm<0 or not isfinite(space_factor) or space_factor<0:
        raise ValueError('Invalid rear-port leakage geometry or Q')
    if enclosure_depth_cm is not None and (not isfinite(enclosure_depth_cm) or enclosure_depth_cm<=0):
        raise ValueError('Distributed enclosure depth must be positive and finite')
    frequency,extra,compliance=_reflex_tuning_estimate(volume_litres,port_area_cm2,
        port_length_cm,enclosure_depth_cm,space_factor,sound_speed_cm_s,density_g_cm3,
        port_extra_correction)
    frequency=round_r8(frequency,1)
    resistance=leakage_resistance_from_ql(leakage_q,frequency,compliance)
    return ReflexLeakagePreparation(frequency,compliance,resistance,round_r8(extra,2))
