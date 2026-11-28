# Multiple Entry Horn Wizard

The two-entry and three-entry methods are `frmMultipleEntry` procedures
311 (`0xaee890`) and 317 (`0xafd9f0`). Both reduce each active driver,
amplifier and rear load to a driving pressure and a complex source impedance.
The portion of the main horn after the last entry contributes a termination
impedance. Each offset driver can inject through its own throat duct.

For a section with the recovered forward matrix A,B,C,D,

    Qout = A Qin + C Pin
    Pout = B Qin + D Pin

The driver presents Pin = Ps − Zs Qin. At an offset entry, the duct outlet
and the main horn share a pressure; their volume velocities add. The Python
solver traverses the horn backwards twice to obtain the affine relation
between the mouth-side volume velocity and the throat residual. It then
recovers all the driver flows from the fitted downstream flow. Source
pressures are in dyn/cm², impedances in native cgs, and flows in cm³/s.

`python analysis/recovery/multiple-entry/build_native.py` builds the numeric
fixture using the existing PE image and numeric Variant host.
`python -m unittest discover -s tests -p test_multiple_entry.py` exercises it.
Operations 372 and 373 enter the original simultaneous solve at `0xaf3255`
and `0xb03aeb`. The fixture supplies prepared matrix, load and source fields
at their original local offsets and captures the final per-driver flows and
downstream flow. Comparisons cover identity sections, mixed Con and Exp
sections, real ducts, complex drives, and three frequencies.
