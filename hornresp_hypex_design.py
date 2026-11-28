"""Original Hypex system-design equations and native numeric output preparation."""
from dataclasses import dataclass
from math import floor, isfinite, log, pi, sqrt

from hornresp_design import design_driver_parameters
from hornresp_drivers import scale_driver_parameters
from hornresp_radiation import piston_radiation_impedance
from hornresp_resize import _format_parameter
from hornresp_topologies import hyperbolic_cutoff_hz


@dataclass(frozen=True)
class HypexDesign:
    throat_area_cm2: float
    mouth_area_cm2: float
    length_cm: float
    parameter: float
    sd_cm2: float
    re_ohm: float
    bl_tm: float
    cms_m_per_n: float
    rms_ns_per_m: float
    mmd_grams: float
    front_volume_cm3: float
    front_area_cm2: float
    rear_volume_litres: float
    rear_depth_cm: float
    space_factor: float = 2.0
    sound_speed_cm_s: float = 34400.0
    density_g_cm3: float = .001205
    driver_counts: tuple[int, int, int, int] = (1,1,1,1)
    upper_corner_hz: float | None = None

    def approximate(self, profiles=("Con",), *, lengths_cm=None, junction_areas_cm2=None):
        """Approximate the formatted geometry written by the design tool."""
        from hornresp_hypex_approximator import approximate_hypex

        return approximate_hypex(
            self.throat_area_cm2, self.mouth_area_cm2, self.length_cm, self.parameter,
            profiles, lengths_cm=lengths_cm, junction_areas_cm2=junction_areas_cm2,
        )

    @property
    def raw_cutoff_hz(self):
        """F12 from the committed geometry before native display formatting."""
        return hyperbolic_cutoff_hz(self.throat_area_cm2, self.mouth_area_cm2,
                                   self.length_cm, self.parameter, self.sound_speed_cm_s)

    @property
    def cutoff_hz(self):
        """The two-decimal F12 field used by finite-horn wavefront selection."""
        return _format_parameter(self.raw_cutoff_hz,2)

    @property
    def curved_wavefront(self):
        """Whether normal setup selects the sampled reverse path for finite Ang."""
        mouth_radius=sqrt((self.mouth_area_cm2*pi)/(self.space_factor or 4))
        ratio=((4*self.cutoff_hz)*mouth_radius)/self.sound_speed_cm_s
        return _format_parameter(ratio,2)>=1


def _hypex_specification_values(lower_hz, upper_hz, throat_area_cm2, area,
        re_ohm, rear_volume_litres, space_factor, speed, density):
    """0x8216D8..0x82230B, SI arithmetic before the original formatters."""
    throat=throat_area_cm2*1e-4
    rear=rear_volume_litres*1e-3
    lower=lower_hz*(pi+pi)
    upper=upper_hz*(pi+pi)
    center=sqrt(upper*lower)
    quality=center/(upper+lower)
    matched=(throat*speed)/((quality*2)*center)
    if matched==rear:
        raise ValueError('The native Hypex rear-volume transformation is singular')
    ratio=matched/abs(matched-rear)
    volume=ratio*rear
    compliance=volume/(((speed**2)*density)*(area**2))
    acoustic_quality=((ratio+1)*throat*speed)/(volume*center)
    mechanical_quality=10/sqrt(ratio+1)
    resonance=center/sqrt(ratio+1)
    resistance=1/((compliance*resonance)*mechanical_quality)
    denominator=((1/quality)-(1/10))-(1/acoustic_quality)
    if compliance<=0 or denominator<=0:
        raise ValueError('The native Hypex equations cannot determine a suitable driver')
    electrical_quality=(1/denominator)/sqrt(ratio+1)
    total_mass=1/((resonance**2)*compliance)
    radiation=piston_radiation_impedance(area,2,resonance/speed,speed*100,density/1000)
    reactance=radiation.imag*(area/((speed*100)*(density/1000)))
    air_mass=((area*((density*reactance)*speed))/resonance)
    diaphragm_mass=total_mass-air_mass
    force=sqrt(re_ohm/((compliance*resonance)*electrical_quality))
    front=((4/(sqrt(2.0)+sqrt(2.0)+3))*(quality**2))*matched
    parameter=(volume*lower)/((throat*speed)*(ratio+1))
    mouth=(pi*(speed/(lower_hz*(pi+pi)))**2)/(4/space_factor)
    length=_hypex_length(lower_hz,throat,mouth,parameter,speed)
    return mouth,parameter,force,compliance,resistance,diaphragm_mass,front,length


def _hypex_length(lower_hz, throat, mouth, parameter, speed):
    plus=parameter+1
    linear=-sqrt((mouth*4)/throat)
    discriminant=linear**2-(4*plus)*(1-parameter)
    factor=log((sqrt(discriminant)+-linear)/(2*plus))
    return factor/((lower_hz*(pi+pi))/(100*speed))


def design_hypex_from_specifications(lower_hz, upper_hz, throat_area_cm2, sd_cm2,
        re_ohm, rear_volume_litres, *, space_factor=2.0,
        sound_speed_cm_s=34400.0, density_g_cm3=.001205,
        fixed_area_series=1, fixed_area_parallel=1, area_series=1, area_parallel=1):
    """0x81F650 Hypex From Specifications, for a prepared effective driver.

    Return the actual field values after scientific Cms and decimal numeric
    formatting. The driver specification is chosen by the original equations,
    including Qms=10 before the coupled horn/rear-volume transformation.
    Sd and Re are entered record values. Counts reproduce the native effective
    inputs and the inverse area-count scaling of generated record driver fields.
    """
    if not all(isfinite(x) and x>0 for x in (lower_hz,upper_hz,throat_area_cm2,
            sd_cm2,re_ohm,rear_volume_litres,sound_speed_cm_s,density_g_cm3)) or not isfinite(space_factor) or space_factor<0:
        raise ValueError('Hypex specification values must be positive and finite')
    if not .01<=lower_hz<=upper_hz<=99999.99000000001:
        raise ValueError('Hypex corner frequencies must increase within .01..99999.99 Hz')
    space=4 if space_factor==0 else space_factor
    counts=(fixed_area_series,fixed_area_parallel,area_series,area_parallel)
    effective_area,_,_,effective_re,*_=scale_driver_parameters(sd_cm2*1e-4,1,1,re_ohm,1,1,0,*counts)
    values=_hypex_specification_values(lower_hz,upper_hz,throat_area_cm2,effective_area,
        effective_re,rear_volume_litres,space,sound_speed_cm_s/100,density_g_cm3*1000)
    mouth,parameter,force,compliance,resistance,mass,front,length=values
    prepared=[]
    for value,scale in ((mouth,10000),(front,1e6)):
        number=_format_parameter(value*scale,2)
        if number>99999.99000000001: number=_format_parameter(number,1)
        prepared.append(number)
    mouth,front=prepared
    length=_format_parameter(length,2)
    parameter=_format_parameter(parameter,2)
    force=_format_parameter(force/area_series,2)
    if compliance<=0 or mass<=0 or resistance<=0:
        raise ValueError('The native Hypex design has nonpositive driver parameters')
    compliance=_format_parameter((compliance*area_series)*area_parallel,3)
    resistance=_format_parameter(resistance/(area_series*area_parallel),2)
    mass=_format_parameter((mass/(area_series*area_parallel))*1000,2)
    if not .01<=mouth<=999999.9 or not .01<=length<=99999.99000000001 or not 0<=parameter<=99999.99000000001:
        raise ValueError('Native Hypex geometry is outside the control range')
    if not all(.01<=x<=99999.99000000001 for x in (force,resistance,mass)) or not 9.99e-99<=compliance<=9.99e99:
        raise ValueError('Native Hypex driver outputs are outside the control range')
    front=min(999999.9,max(.01,front))
    depth=_hypex_rear_depth(rear_volume_litres*1000,effective_area)
    effective_sd=effective_area*10000
    area=throat_area_cm2 if throat_area_cm2>effective_sd else _format_parameter(effective_sd,2)
    if area>99999.99000000001:
        raise ValueError('Native Hypex front chamber area exceeds the control range')
    return HypexDesign(throat_area_cm2,mouth,length,parameter,sd_cm2,re_ohm,
        force,compliance,resistance,mass,front,area,rear_volume_litres,depth,
        space_factor,sound_speed_cm_s,density_g_cm3,counts,upper_hz)


def _hypex_rear_depth(volume_cm3, area_m2):
    diameter=_format_parameter(floor(((4*volume_cm3)/pi)**(1/3)*100)/100,2)
    piston=_format_parameter(floor((volume_cm3/(1e4*area_m2))*100)/100,2)
    return min(99999.99000000001,max(.01,min(diameter,piston)))


def _with_driver_values(lower_hz, upper_hz, parameter, driver, area, space, speed):
    lower=lower_hz*(pi+pi)
    resonance=driver.fs_hz*(pi+pi)
    vas=driver.vas_litres/1000

    def at_upper(upper_hz):
        upper=upper_hz*(pi+pi)
        center=sqrt(upper*lower)
        return center,center/(upper+lower)

    def rear_and_loss(center,quality):
        rear_factor=(center/resonance)**2-1
        multiplier=sqrt(rear_factor+1)
        denominator=((1/quality)-(1/(driver.qes*multiplier)))-(1/(driver.qms*multiplier))
        return rear_factor,denominator

    if parameter is None:
        center,quality=at_upper(upper_hz)
        rear_factor,denominator=rear_and_loss(center,quality)
    else:
        low,high=lower_hz,40000.0
        rear_factor=denominator=0.0
        while True:
            upper_hz=(low+high)/2
            center,quality=at_upper(upper_hz)
            # The native early exit keeps the last computed rear factor and loss.
            if resonance>center:
                break
            rear_factor,denominator=rear_and_loss(center,quality)
            if denominator==0:
                raise ValueError('The native Hypex acoustic quality is singular')
            target=(parameter*center)*(1/denominator)
            if target>lower:
                low=upper_hz
            else:
                high=upper_hz
            if abs(high-low)<.1:
                break

    if rear_factor==0 or denominator==0:
        raise ValueError('The native Hypex rear-volume or quality calculation is singular')
    rear=vas/rear_factor
    acoustic_quality=1/denominator
    throat=((vas*center)*acoustic_quality)/(speed*(rear_factor+1))
    if throat<0:
        throat=area/4
    matched=(throat*speed)/((quality*2)*center)
    front=((4/(sqrt(2.0)+sqrt(2.0)+3))*(quality**2))*matched
    if parameter is None:
        parameter=(vas*lower)/((throat*speed)*(rear_factor+1))
    mouth=(pi*(speed/lower)**2)/(4/space)
    length=_hypex_length(lower_hz,throat,mouth,parameter,speed)
    return upper_hz,throat,mouth,length,parameter,front,rear


def design_hypex_with_driver(lower_hz, sd_cm2, mmd_grams, cms_m_per_n, bl_tm, re_ohm,
        rms_ns_per_m, *, upper_hz=None, parameter=None, space_factor=2.0,
        sound_speed_cm_s=34400.0, density_g_cm3=.001205, rear_volume_in_cm3=False,
        fixed_area_series=1, fixed_area_parallel=1, area_series=1, area_parallel=1):
    """Original With Driver design for entered E-M fields and one upper-corner option.

    Supply either upper_hz or T parameter (.5 through .8). E-M fields retain
    their record values. The native count scales feed geometry and calculator
    preparation. The physical rear volume is always returned in litres.
    """
    limit=99999.99000000001
    if not isfinite(lower_hz) or not .01<=lower_hz<=limit:
        raise ValueError('Hypex lower corner must be within .01..99999.99 Hz')
    if (upper_hz is None)==(parameter is None):
        raise ValueError('Supply either upper_hz or parameter')
    if upper_hz is not None and (not isfinite(upper_hz) or not lower_hz<=upper_hz<=limit):
        raise ValueError('Hypex upper corner must be at least the lower corner and at most 99999.99 Hz')
    if parameter is not None and (not isfinite(parameter) or not .5<=parameter<=.8):
        raise ValueError('Hypex flare parameter must be within .5.. .8')
    if not isfinite(space_factor) or space_factor<0 or not isinstance(rear_volume_in_cm3,bool):
        raise ValueError('Invalid Hypex radiation factor or rear volume unit selection')
    counts=(fixed_area_series,fixed_area_parallel,area_series,area_parallel)
    sd,mmd,cms,re,bl,rms,_=scale_driver_parameters(sd_cm2,mmd_grams,cms_m_per_n,
        re_ohm,bl_tm,rms_ns_per_m,0,*counts)
    driver=design_driver_parameters(sd,mmd,cms,bl,re,rms,sound_speed_cm_s=sound_speed_cm_s,
        density_g_cm3=density_g_cm3)
    area=sd*1e-4
    upper_hz,throat,mouth,length,parameter,front,rear=_with_driver_values(lower_hz,upper_hz,parameter,
        driver,area,space_factor or 4,sound_speed_cm_s/100)
    throat=_format_parameter(throat*10000,2)
    mouth=_format_parameter(mouth*10000,2)
    if mouth>limit:
        mouth=_format_parameter(mouth,1)
    length=_format_parameter(length,2)
    parameter=_format_parameter(parameter,2)
    if not (.01<=throat<=limit and .01<=mouth<=999999.9 and .01<=length<=limit and 0<=parameter<=limit):
        raise ValueError('Native Hypex geometry is outside the control range')
    front=_format_parameter(front*1e6,2)
    if front>limit:
        front=_format_parameter(front,1)
    front=min(999999.9,max(.01,front))
    rear_scale=1e6 if rear_volume_in_cm3 else 1000
    rear=min(limit,max(.01,_format_parameter(rear*rear_scale,2)))
    rear_litres=rear/1000 if rear_volume_in_cm3 else rear
    depth=_hypex_rear_depth(rear if rear_volume_in_cm3 else 1000*rear,area)
    effective_sd=area*10000
    front_area=throat if throat>effective_sd else _format_parameter(effective_sd,2)
    if front_area>limit:
        raise ValueError('Native Hypex front chamber area exceeds the control range')
    return HypexDesign(throat,mouth,length,parameter,sd_cm2,re_ohm,bl_tm,cms_m_per_n,rms_ns_per_m,
        mmd_grams,front,front_area,rear_litres,depth,space_factor,sound_speed_cm_s,density_g_cm3,counts,upper_hz)
