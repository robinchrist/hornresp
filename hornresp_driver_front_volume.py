"""Driver Front Volume and axial cross-sectional area from Hornresp 60.60."""

from dataclasses import dataclass
from math import atan, copysign, isfinite, pi


@dataclass(frozen=True)
class DriverFrontVolume:
    volume_cm3: float
    cross_section_cm2: float

    @property
    def volume_litres(self):
        """Volume in litres. The calculator's FrontChamber takes volume_cm3."""
        return self.volume_cm3/1000


def driver_front_volume(d1_mm, d2_mm, d3_mm, h1_mm, h2_mm, h3_mm):
    """Solve the air pocket between the front plane and the driver diaphragm.

    D1 is the inside diameter of the sealing strip, D2 is the inside
    diameter of the suspension, and D3 is the dust cap diameter.
    H1 is sealing strip thickness. H2 and H3 measure from the front
    plane to the dust cap edge and center, respectively.
    """
    if not all(isfinite(v) and v >= 0 for v in (d1_mm, d2_mm, d3_mm, h1_mm, h2_mm, h3_mm)):
        raise ValueError('Driver front dimensions must be finite and nonnegative')
    if not d1_mm >= d2_mm >= d3_mm:
        raise ValueError('Driver front diameters must satisfy D1 ≥ D2 ≥ D3')
    if h1_mm > h2_mm:
        raise ValueError('Suspension depth H2 must be at least the sealing strip thickness H1')
    r1, r2, r3 = d1_mm/2, d2_mm/2, d3_mm/2
    sag = h2_mm-h3_mm
    if abs(sag) > r3:
        raise ValueError('Dust cap center must be within one cap radius of its edge depth')

    cone_height = h2_mm-h1_mm
    cap_volume = pi*sag*(3*r3*r3+sag*sag)/6
    volume = pi*r1*r1*h1_mm+pi*cone_height*(r2*r2+r2*r3+r3*r3)/3-cap_volume

    if not sag:
        cap_section = 0.
    elif abs(sag) == r3:
        cap_section = copysign(pi*r3*r3/2, sag)
    else:
        circle_radius = (r3*r3+sag*sag)/(2*sag)
        center_offset = circle_radius-sag
        cap_section = circle_radius**2*atan(r3/center_offset)-center_offset*r3
    section = d1_mm*h1_mm+cone_height*(r2+r3)-cap_section
    return DriverFrontVolume(volume/1000, section/100)
