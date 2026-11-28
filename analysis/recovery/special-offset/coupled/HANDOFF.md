# CH1 side-port route

The acoustic and source assembly follows the original Hornresp 60.60
`0x1135b80` branch with low `0x11871b4` and `0x1188412` set. The original
CH1 label is selected in `0x8281f0` case 12 from the UTF-16 string at
`0x45c058`. The side-port selection guard is in `0x909df0`. Geometry and
source inputs to this fixture are already prepared.

## Acoustic contract

`SpecialOffsetCoupled(segments, port, front_chamber=None,
front_chamber_lumped=False, leakage_resistance=0)` takes four entered
Con, Exp, Par or Cyl segments and a `SpecialOffsetPort`. The colocated
diaphragm entry is at S2. The three-segment line runs backward to the closed
S1 end and forward to a junction at S3. The closed S3–S4 tail and the
radiating side port share that junction pressure. The opposite driver face
drives the fourth segment from S4 to its piston radiation at S5. The two
loaded faces add at the driver mechanics.

Positive leakage shunts the closed-line impedance. The optional opposite
chamber takes `(litres, depth_cm)`. Its distributed mode transforms the
opposite horn input through a cylinder of area `1000 * litres / depth_cm`.
Its lumped mode adds the chamber admittance `j * omega * Cac` in parallel with
the horn input and sends the resulting chamber-to-horn flow into the fourth
segment. A cylindrical side port can use the native two-decimal correction.
An entered taper uses its geometric length.

`special_offset_coupled_load` returns `SpecialOffsetLoad`. Bind the cgs
`first_face_impedance` and `second_face_impedance` directly to
`main_driver_network`. For each radiator, multiply the returned flow ratio
by final diaphragm volume velocity in SI. Multiply the pressure ratio by
that diaphragm volume velocity and by `1e5` for Pa. Radiated power is
`radiation_impedance.real * abs(outlet_flow_SI)**2 * 1e5`. The front radiator
describes S5 and the rear radiator describes the side port. Combined phase
uses front outlet minus side outlet flow. At zero spacing the native early
cancellation check compares the side outlet to diaphragm flow itself.

## Native verification

```sh
python analysis/recovery/special-offset/coupled/build_native.py
python analysis/recovery/special-offset/coupled/validate.py
```

The private oracle rebuilds the mapped PE, removes only the existing SEH
bookkeeping patches on the exercised paths, restores the `0x1134990` entry
prologue at runtime, and supplies bounded prepared Variant/control inputs.
The original source network, acoustic load, wave propagation, powers and
output selectors run before each capture. Original Windows controls and
upstream setup/classification remain outside this fixture.

| Operation | Original capture |
| --- | --- |
| 342 | Five complex cgs loads before conversion at return PC `0x1139a44` |
| 343 | Diaphragm flow, front and side outlet flows, front pressure, and both powers once `0x11877b4` is set |
| 344 | Side pressure, both piston loads, first driver-face load, electrical impedance at the same stop |
| 347–350 | Pressure, SPL, phase degrees, reference phase radians, powers and outlet flows after `0x1187740` is written in degrees. Front, rear, combined at 0 cm, combined at 175 cm |

The captured loads come from saved `0x1135b80` decompilation lines 1737–1756,
1959–2179, 2184–2713, and 2714–2939. Forward front flow is written at lines
4285–4439 and used in front power at 4462–4474, front phase at 4808–4815,
and combined phase at 5249–5258. The zero-spacing cancellation check is at
5092–5098. Saved sources and their hashes are in the parent
`source-evidence.json`.
