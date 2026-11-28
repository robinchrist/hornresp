import cmath
from math import pi
from pathlib import Path
import struct
import subprocess
import unittest

from hornresp_multiple_entry import solve_entry_network
from hornresp_topologies import NativeHornSegment, segment_transfer

NATIVE = Path(__file__).resolve().parents[1]/'analysis/recovery/multiple-entry/native'
IDENTITY = ((1, 0j), (0j, 1))


def original(sources, impedances, main, sides, tail):
    count = len(sources)
    values = [part for z in (*sources, *impedances, tail) for part in (z.real,z.imag)]
    for (a,b),(c,d) in (*main,*sides):
        values.extend((a.real,b.imag,c.imag,d.real))
    packet = struct.pack('<I32d', 370+count, *values, *([0.]*(32-len(values))))
    reply = subprocess.run([str(NATIVE/p) for p in ('oracle','image.bin','helpers.bin')],
                           input=packet, capture_output=True, check=True, timeout=5)
    numbers = struct.unpack('<10d',reply.stdout)
    return tuple(complex(x,y) for x,y in zip(numbers[::2],numbers[1::2]))


class MultipleEntryTests(unittest.TestCase):
    def test_assembled_acoustic_network_against_original_solvers(self):
        for count in (2,3):
            drives = (5+1j, -4+2j, 3-.25j)[:count]
            impedances = (.08+.13j, .12-.2j, .16+.17j)[:count]
            tail = .19-.06j
            for f in (30, 500, 3000):
                k = 2*pi*f/34400
                paths = [segment_transfer(s,k,34400*.001205) for s in (
                    NativeHornSegment('Con',100,200,17), NativeHornSegment('Exp',200,350,28))]
                tubes = [segment_transfer(s,k,34400*.001205) for s in (
                    NativeHornSegment('Cyl',35,35,2.1),NativeHornSegment('Cyl',42,42,3.4))]
                for sections, sides in (([IDENTITY]*2,[IDENTITY]*2),(paths,[IDENTITY]*2),(paths,tubes)):
                    main, ducts = sections[:count-1], sides[:count-1]
                    with self.subTest(count=count, f=f, main=main, ducts=ducts):
                        r = solve_entry_network(drives,impedances,main,ducts,tail)
                        data = original(drives,impedances,main,ducts,tail)
                        for want, got in zip((*data[:count],data[3]), (*r.driver_flows,r.downstream_flow)):
                            self.assertTrue(cmath.isclose(got,want,rel_tol=2e-9,abs_tol=1e-10),(got,want))
