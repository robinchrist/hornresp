# Ordinary chamber and PR binding — 2026-11-01

Stable code: `hornresp_chambers.py::normal_rear_chamber_load` and
`distributed_lined_chamber_load`; tests in NormalRearBindingTests.
Root owns `hornresp.py` and public dataclasses; this agent did not edit them.
Private driver fixture is frozen; shared root oracle was not rebuilt.

## Ordinary unlined rear load

`normal_rear_chamber_load(f,Vrc,Lrc=0,*,port_load=None,lumped=True,
leakage_resistance=0,sound_speed=34400,density=.001205)` returns native cgs.

- Require positive finite frequency/Vrc/c/rho; distributed requires Lrc>0.
- No port_load selects the native Unlined sealed branch. Lumped uses pure
  compliance; distributed uses -i*rho*c/[A*tan(k*Lrc)], A=1000*Vrc/Lrc.
- A prepared nonzero finite port_load selects Vented. Lumped shunts compliance;
  distributed transforms the termination through a cylinder of area A/length Lrc.
  Positive leakage shunts AFTER this chamber transform; nonpositive bypasses.
- Unlined/Lined sealed branches jump straight to10de729, bypassing the vented
  leakage block. New API rejects nonzero sealed leakage; do not infer a shunt.
- Normal port_load is `cylindrical_port_load(f,Ap,Lpt,space,c,rho,prepared_added)`.
  It includes exact piston termination; do not add the radiation-length estimate
  again. Added length is already selected/decimal-rounded, not calculated here.

Vented output uses existing `vented_rear_output` with SAME Vrc,Lrc,lumped,leakage
and effective port length. It subtracts leakage flow first, then propagates
through distributed chamber if selected, then port. Q is m³/s RMS, P is Pa RMS;
no additional rear sign inversion. It satisfies Pmouth=Qmouth*Zpiston*1e5.
Root applies rear polarity in the combined radiation helper, not this transport.

## Lined sealed branch

`distributed_lined_chamber_load(f,Vrc,Lrc,t,Sd,Fr,slow_transition=False,c,rho)`
composes existing native geometry preparation with lined_chamber_load.
Dimensions are litres/cm/cm²; Fr retains native entered units (arithmetic Fr/1000).
Positive finite dimensions and nonnegative finite Fr; native fill/thickness guard
still rejects filled volume or t>=Lrc. The low-level original helpers remain.

Native Lined and Vented are mutually exclusive selectors in79a390/10d8070.
Do not expose lined+port or lined+PR or add leakage to this sealed branch.
Lumped Lined uses pure compliance, the same as lumped Unlined; its material
parameters are not applied by the native frequency branch.

The slow_transition flag118728a chooses a three-times transition span. Saved
00909df0.c4639..4657 sets it from numeric UI fields4 or5 equalzero. Ordinary
normal horns have both endpoint areas positive, supporting false. Do not extend
this binding to zero-area/direct-radiator modes without following their caller.
Lined preparation op132 and frequency op128 execute separately: this is an
original-native component composition, not one uninterrupted whole-main run.

## Passive radiator continuation (existing recovered subsystem)

For one PR supply Sd[cm²], Mms[g], Cms[m/N], Rms[Ns/m], added_mass[g], count.
`passive_radiator_load` applies native count scaling exactly once: area/mass/Rms
multiply by count; Cms divides. It includes aggregate-area piston radiation plus
reflected mechanical impedance. Feed that cgs load into normal_rear_chamber_load
as port_load; this executes the Vented branch with PRflag1187728 selected.
No cylindrical port length, added port length or lining belongs to this branch.

Original10db9c7..10dbbeb captures pure-piston resistance at main local1296 BEFORE
adding mechanical R, and total resistance at1289 afterward. Main4949..4954 then
multiplies rear power by `R_piston/R_total`. Public driver binding:

```
pr = passive_radiator_load(f,Sd,Mms,Cms,Rms,added_mass,count,space,c,rho)
rad = piston_radiation_impedance(Sd*count,space,2*pi*f/c,c,rho)
rear = normal_rear_chamber_load(f,Vrc,Lrc,port_load=pr,lumped=...,leakage_resistance=...)
driver = main_driver_network(...,rear_load=rear,rear_radiation_fraction=rad.real/pr.real,...)
Qpr,Pface = rear_chamber_output(f,driver.volume_velocity,rear,Vrc,Lrc,lumped,leak,c,rho)
```

Qpr is the chamber-throat flow unchanged through the PR output branch; no port
cylinder. Pface is TOTAL acoustic face pressure, including the mechanical PR
impedance: `Qpr*pr*1e5` Pa. Radiation-only pressure `Qpr*rad*1e5` is a derived
quantity, NOT the original returned local pressure. Radiated power per face is
`abs(Qpr)**2*rad.real*1e5`, matching the leakage-corrected main rear power times
the native radiation fraction. Counted reference radiation uses the existing
additional driver array counts separately; do not scale PR count a second time.

Original PR display branch is10b3460.c2551..2586. It only reads Q/P to form peak
velocity/pressure displays; no mechanical pressure subtraction or port transfer
changes the complex Q/P. New native586/587 reaches that branch and captures after
its pressure store. It counts0 cylinders for lumped,1 chamber cylinder distributed.
Combined radiation uses Qpr directly with its existing rear phase/sign convention.

## Native fixture and receipt

New ops582(lumped)/583(distributed) inputs:
[f,Vrc_litres,Lrc,Ap,Lpt,prepared_added_length,space,Rleak,0,0,0,0].
They start at original10dbc0a, execute piston→port cylinder→chamber→leakage;
return real/imag rear acoustic load. Capture is final original local move,
after leakage when enabled. No arithmetic instruction patches added.

New ops584(lumped)/585(distributed) inputs:
[f,Vrc,Lrc,PR_Sd,PR_Mms_g,PR_Cms,PR_Rms,added_mass_g,count,space,Rleak,0].
They start at original10db9c7 and continue into the SAME chamber/leakage path.
Return rear load real/imag, pure piston resistance, total PR resistance.

New ops586(lumped)/587(distributed) use prior transport packet layout:
[f,Cac,A_chamber,Lrc,Rleak,Qreal_cm3_s,Qimag_cm3_s,Preal_cgs,Pimag_cgs,
 total_PR_area_cm2,0,0]. They select original PR output branch and return complex
Q[cm³/s],P[cgs], the two peak-display numeric stores and cylinder count.
These displays are not the RMS physical output fields exposed to root.

`python analysis/recovery/chamber-binding/validate.py` records10 passing tests,
67 native calls with exact100-byte requests,80-byte results and source/artifact
hashes. Nominal/branch coverage: unlined sealed3 cases; ordinary vented6 reverse,
main-driver and output chains; lined7 geometry/frequency compositions including
Fr0 and both blend spans; PR4 load/driver/output/radiated-power compositions.
Two previous vented tests and three independent tests remain in this focused gate.
No previous broad Cartesian suite repeated, tolerance widening or case removal.

Limits: no UI/startup/Windows execution; prepared runtime rounding remains
external; native x87 vs Python tangent-pole parity is not claimed. No new horn
topology, thermal work, PR maximum-output policy or zero-area caller recovery.
