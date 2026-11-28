"""Multiple Entry Horn Wizard acoustic coupling, in Hornresp's native units."""
from dataclasses import dataclass
from math import isfinite


@dataclass(frozen=True)
class EntryNetworkResponse:
    driver_flows: tuple[complex, ...]  # cm³/s at each diaphragm
    entry_pressures: tuple[complex, ...]  # dyn/cm² in the main horn
    downstream_flow: complex  # cm³/s just downstream of the final injection


def solve_entry_network(source_pressures, source_impedances, between_entries, side_ducts, downstream_impedance):
    """Solve the simultaneous two- or three-entry network at one frequency.

    Each source presents Pdriver = Psource − Zsource * Qdriver. Matrices are
    the original forward row-vector matrices, between successive entries and
    from each offset diaphragm to its entry. The downstream termination can
    include the remaining horn sections and radiation load.
    """
    pressures, impedances = tuple(source_pressures), tuple(source_impedances)
    between_entries, side_ducts = tuple(between_entries), tuple(side_ducts)
    count = len(pressures)
    if count not in (2, 3) or len(impedances) != count or len(between_entries) != count-1 or len(side_ducts) != count-1:
        raise ValueError('Supply two or three drivers and one main and side path for each offset entry')
    for state in (*pressures, *impedances, downstream_impedance):
        if not isfinite(state.real) or not isfinite(state.imag):
            raise ValueError('Prepared source pressures and impedances must be finite')
    # Start at the last junction, impose pressure continuity, remove the injected
    # duct flow, then traverse the preceding horn backwards.
    def upstream(flow, excitations):
        pressure = downstream_impedance * flow
        driver_flows, junctions = [], []
        for i in range(count-1, 0, -1):
            junctions.append(pressure)
            (a, b), (c, d) = side_ducts[i-1]
            q = (d*excitations[i] - pressure)/(d*impedances[i] - b)
            driver_flows.append(q)
            flow -= a*q + c*(excitations[i] - impedances[i]*q)
            (a, b), (c, d) = between_entries[i-1]
            det = a*d-b*c
            flow, pressure = (d*flow-c*pressure)/det, (a*pressure-b*flow)/det
        residual = pressure + impedances[0]*flow - excitations[0]
        return residual, (flow, *reversed(driver_flows)), (pressure, *reversed(junctions))

    try:
        offset = upstream(0j, pressures)[0]
        slope = upstream(1+0j, (0j,)*count)[0]
        downstream_flow = -offset/slope
        _, flows, nodes = upstream(downstream_flow, pressures)
    except ZeroDivisionError as exc:
        raise ValueError('The multiple-entry acoustic network is singular') from exc
    return EntryNetworkResponse(flows, nodes, downstream_flow)
