"""Current Record inputs and axial raster from frmWavefront."""

from math import exp, isfinite, log, pi, sqrt

from hornresp_topologies import NativeHornSegment
from hornresp_wavefront import WavefrontDesign, WavefrontSource


_TOPOLOGIES = frozenset(('normal', 'OD', 'OD1', 'OD2', 'OD3', 'TH', 'TH1',
                         'CH', 'CH1', 'CH2', 'CH3', 'SH1', 'SH2', 'SH3', 'SH4',
                         'PH1', 'PH2', 'PH3', 'PH4'))


def _segment_radii(profile, parameter, first, last, start, stop, count):
    if profile == 'Bes' and first != last:
        exponent = round(parameter)
        if exponent == 0:
            raise ValueError('Current Record Bessel exponent rounds to zero')
        flare = ((last/first)**(2/exponent)-1)/count
        for j in range(start+1, stop+1):
            yield j, round(first*(1+j*flare)**(exponent/2))
        return
    if profile == 'Hyp' and parameter != 99999.99 and first != last:
        ratio = last/first
        rate = log((ratio+sqrt(ratio**2-1+parameter**2))/(1+parameter))/count
        for j in range(1, count+1):
            k = rate*j
            yield j, round(first*((1+parameter)*exp(k)+(1-parameter)*exp(-k))/2)
        return
    for j in range(start+1, stop+1):
        t = (j-start)/count
        if profile == 'Exp':
            current = first*(last/first)**t
        elif profile == 'Par':
            current = sqrt(first**2 + (last**2-first**2)*t)
        else:
            current = first+(last-first)*t
        yield j, round(current)


def wavefront_from_horn(segments, *, resolution=135, driver_area_cm2=None,
                        closed_mouth=False, topology='normal', front_chamber=None,
                        rear_duct=None, front_duct=None):
    """Raster the native Current Record axial view of a calculator horn."""
    segments = tuple(segments)
    if not 1 <= len(segments) <= 4 or any(not isinstance(s, NativeHornSegment) for s in segments):
        raise ValueError('Current Record needs one to four native horn segments')
    if any(left.mouth_area_cm2 != right.throat_area_cm2 for left,right in zip(segments,segments[1:])):
        raise ValueError('Current Record cannot open stepped segments')
    if topology not in _TOPOLOGIES:
        raise ValueError(f'Unknown Current Record topology {topology!r}')
    if resolution not in (81, 135):
        raise ValueError('Current Record uses 81 or 135 elements')
    if driver_area_cm2 is not None and (not isfinite(driver_area_cm2) or driver_area_cm2 <= 0):
        raise ValueError('Driver area must be positive and finite')

    all_sections = segments
    if topology in ('CH', 'CH1') or topology.startswith('SH'):
        segments = segments[:3]
    areas = [segments[0].throat_area_cm2, *(s.mouth_area_cm2 for s in segments)]
    radii = [sqrt(area/pi) for area in areas]
    length, radius = sum(s.length_cm for s in segments), max(radii)
    longitudinal_limit, radial_limit = (51,25) if resolution == 81 else (85,42)
    density = radial_limit/radius if 2*radius > length else longitudinal_limit/length
    design = WavefrontDesign(resolution, 1/density)

    center = resolution//2
    axial = [0.]
    for segment in segments:
        axial.append(axial[-1]+max(1., segment.length_cm*density))
    pixel_radii = [max(1., radius*density) for radius in radii]
    radii = [round(radius) for radius in pixel_radii]

    tapped = topology in ('TH', 'TH1')
    offset_index = {'OD':1, 'OD1':2, 'OD3':1, 'CH1':1}.get(topology, 0)
    if tapped:
        offset_index = 1
    if offset_index >= len(segments):
        raise ValueError(f'{topology} requires a segment after its driver entry')
    front_area = front_chamber.area_cm2 if front_chamber and front_chamber.volume_cm3 else 0
    shaped_chamber = bool(topology in ('CH', 'CH1') and front_duct and front_duct.area_cm2
                          and front_duct.length_cm and front_area)
    aperture = min(areas[0], areas[0] if shaped_chamber else
                   (front_area or driver_area_cm2 or areas[0]))
    cap_radius = 0 if offset_index else max(1, round(sqrt(aperture/pi)*density))

    def wall(x, first, last):
        if 0 <= x < resolution:
            for y in range(first,last+1):
                design.walls.update((x,row) for row in (center-y,center+y) if 0 <= row < resolution)

    wall(0, cap_radius, radii[0])
    last_column, last_radius = 0, 0
    previous_boundary = 0.
    for i, segment in enumerate(segments):
        start, stop = round(previous_boundary), round(axial[i+1])
        count = max(1, round(axial[i+1]-previous_boundary))
        first, last = radii[i:i+2]
        previous = first
        for j, current in _segment_radii(segment.profile, segment.profile_parameter,
                                         first,last,start,stop,count):
            if segment.profile != 'Hyp' or previous <= current:
                wall(j-1,min(previous,current),max(previous,current))
                last_radius = current
            previous, last_column = current, j-1
        previous_boundary = axial[i+1] if segment.profile == 'Hyp' and segment.profile_parameter != 99999.99 else stop
    if closed_mouth:
        wall(last_column,0,last_radius)

    def drive(index, side):
        # The original rounds full coordinates after adding the 20-cell halo.
        x = round(19+axial[index])-19
        radius = pixel_radii[index]-1 if index else cap_radius
        first_y = round(center+20-radius)-20
        last_y = round(center+20+radius)-20
        for y in range(max(0,first_y),min(resolution,last_y+1)):
            design.sources[x,y] = WavefrontSource(side=side)

    drive(offset_index, 1)
    if tapped:
        second = 2 if topology == 'TH1' or len(all_sections) == 3 else 3
        if second >= len(segments):
            raise ValueError(f'{topology} requires a segment after its second driver entry')
        drive(second, -1)
    return design
