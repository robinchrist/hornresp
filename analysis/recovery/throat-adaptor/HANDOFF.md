# Throat adaptor in the ordinary horn calculator

Pass the adaptor as `front_neck=NativeHornSegment(...)` alongside
`front_chamber=FrontChamber(...)` to `calculate_horn` or `calculate_sweep`.
The adaptor activates with nonzero chamber volume and area. A shaped
Con, Exp or Par adaptor has inlet area Ap1, outlet area S1, and length Lp.
A cylinder has area Ap1 throughout. OD, OD1 and OD2 use the cylindrical
form at the selected split even if a flare caption is present. SH1 through
SH4 support a shaped or cylindrical adaptor in front of the main horn.
Their absorber neck shares the Ap/Lp fields with the front adaptor and
is a separate selection. The existing compound controls are unchanged.

The branch at `0x10d8070` reads the Ap1 caption and all four geometric
fields before adding adaptor impedance to the bare horn. It transforms
this termination through the throat chamber to the driver, using the
distributed chamber matrix or the lumped chamber admittance. The first
forward leg starts from the driver and crosses the chamber and then the
adaptor. Normal and offset horns use `0x10b3460`; stubbed horns use
`0x11308b0`. The throat-impedance chart stays at the selected bare horn.

For an ordinary or stubbed horn, the original local peak chart moves to
**Throat Adaptor Entry**. For an offset horn it moves to **Throat Port
Exit**, using the total flow leaving the adaptor before the two horn
branches split. Both use Ap1 as the velocity denominator. The physical
`throat`, `mouth` and `throat_adaptor_entry` stations remain accessible.
The chart captions are selected at `0x8d2bf0`; use `native=False` to
chart the physical horn throat explicitly.

The packaged help excludes adaptors from single-segment horn directivity.
Rear port directivity remains a separate outlet. The Acoustical Power
Sample at `0xcc2a40` obtains harmonic geometry from S1/S2/L12 or its
selected horn section and uses solved acoustic power. The adaptor
affects the power through its acoustic load.

## Native verification

Run `python analysis/recovery/throat-adaptor/build_native.py`, then run
`python -m unittest discover -s tests -p test_throat_adaptor.py`. Both
packets execute the original load setup at `0x10c0d20` and solver at
`0x10d8070` on the private image. They prepare the caption, geometry
and source controls using the topology harness.

| Operation | Original numeric capture |
| --- | --- |
| 406 | Complex front load at `0x10de729`, then diaphragm flow, selected and mouth station peaks, and radiated power at `0x10e1367` |
| 407 | Complex radiating mouth flow and pressure at `0x10e1367` |

There are 32 original calls across 16 records. They cover all four
profiles, seven specialized topology variants, distributed and lumped
chambers, convergent flares, and inactive adaptor and chamber gates.
Public tests also exercise the sweep station chart, directivity control,
and exact-frequency Power Sample. The supplied binary and IDA database
are read-only inputs.
