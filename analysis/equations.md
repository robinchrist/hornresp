# Recovered equations

Target SHA-256: `7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
Addresses are preferred-image virtual addresses. Names below are analytical
names, not recovered source identifiers. The implemented routines below have
**isolated native arithmetic comparisons** in addition to static transcription.
Full-application comparison remains pending; see `native-oracle/README.md`.

## Complex cosine — 0x01116af0

For real inputs x and y, interpreted as z = x + i y:

```
Re = cos(x) * (exp(-y) + exp(y)) / 2
Im = -sin(x) * (exp(y) - exp(-y)) / 2
```

Native arguments `[ebp+8]` and `[ebp+12]` are Variant input pointers x and y;
`[ebp+16]` and `[ebp+20]` are output pointers. The real path uses `fcos` at
0x01116b9d and adds the exponential values at 0x01116baf. The imaginary path
uses `fsin` at 0x01116c43, negates it at 0x01116c52, and subtracts the
exponentials at 0x01116c57. Both divide by the double at 0x00401450 (2.0).
Evidence: `initial/evidence/complex-cos.asm`.

## Complex sine — 0x01117010

```
Re = sin(x) * (exp(-y) + exp(y)) / 2
Im = cos(x) * (exp(y) - exp(-y)) / 2
```

Same argument arrangement. `fsin` at 0x011170bd and `fcos` at 0x01117163;
sum at 0x011170cf; difference at 0x01117175. There is no imaginary sign
negation. Evidence: `initial/evidence/complex-sin.asm`.

## Real hyperbolic functions

```
0x0111b240: cosh(x) = (exp(x) + exp(-x)) / 2
0x0111b370: sinh(x) = (exp(x) - exp(-x)) / 2
```

Input is the Variant pointer at `[ebp+12]`; `[ebp+8]` is return storage.
The first exponential is of the negated input; it is stored as a double.
The second is of the input. The operations at 0x0111b2e6 and 0x0111b416
are respectively addition and subtraction, followed by division by 2.0.
Evidence: `initial/evidence/hyperbolic.asm`.

## Common semantics and limits

The x87 `fldl2e`, multiply, `frndint`, `f2xm1`, `fld1`, add, `fscale`
sequence implements exponentiation. The relevant import table entries are
`__vbaVarVargNofree` at 0x00401020, `__vbaR8Var` at 0x0040124c,
and `__vbaVarNeg` at 0x004012c0. See `initial/evidence/pe-headers.txt`.

Python accepts numeric values and returns ordinary float/complex values.
It does not emulate VB Variant coercions, aliasing between input/output
arguments, VB exceptions, or the x87 compatibility division branch controlled
by 0x01187000. The role of that flag has not been independently established.
No bit-exact claim is made: x87 extended intermediates and native transcendental
instructions differ from Python's binary64/libm evaluation.

Explicit exponential differences are preserved rather than replaced by
`math.sinh`/`cmath`. Near zero they can lose precision; at large magnitude
exponentials overflow. Tests document Python's behavior, not measured VB error
behavior. Finite moderate inputs are compared with independent standard-library
functions, including sign, symmetry, and origin cases.

`initial/evidence/math-callers.json` lists direct calls found by decoding
heuristic prologue spans. It does not cover indirect calls or prove complete
caller coverage. The physical role of each caller is still being recovered.

Run tests: `python3 -m unittest discover -s tests -v`.

## Complex multiplication and division

0x01134280 and 0x01134390 calculate the real and imaginary parts of `(a+ib)(c+id)`:
`ac-bd` and `ad+bc`. Python's built-in multiplication matches the native grid.

0x011344a0 and 0x01134720 calculate complex division:

```
c = 1e-99 if c == 0 else c
d = 1e-99 if d == 0 else d
Re = (a*c + b*d) / (c*c + d*d)
Im = (b*c - a*d) / (c*c + d*d)
```

Each zero denominator component is replaced independently in caller storage.
`complex_divide` returns both quotient and adjusted denominator, preserving this
observable side effect. The exponent and base are explicit stack immediates at
0x0113454c–0x01134558. Native tests check both the result and changed inputs.
Evidence: `initial/evidence/complex-arithmetic.asm`, repaired pseudocode under
`vb6-expanded/`, and the per-invocation native validation receipt.

## Complex square root — 0x011171d0

```
r = sqrt(x*x + y*y)
Re = sqrt((r+x)/2)
Im = Sgn(y) * sqrt((r-x)/2)
```

The inputs and outputs are four Variant pointers. `Sgn(0)` is zero, so a
strictly negative real input with exactly zero imaginary part produces zero,
not the usual imaginary square root. Both positive and negative imaginary
inputs and the axis case have been executed natively. Keep this behavior:
substituting `cmath.sqrt` changes the exponential-segment calculation.
The helper signature and SP correction are described in `vb6-expanded/README.md`.

## Magnitude, logarithm and real powers

0x011169b0 returns `sqrt(x**2 + y**2)`. It uses two Variant power operations,
then addition and x87 square root. It does not use an overflow-resistant hypot.

0x01116cb0 returns:

```
Re = log(sqrt(x**2 + y**2))
Im = atan(y/x)
```

There is no quadrant correction. For example, `log(-2+0i)` has imaginary part
zero. A zero real component attempts division by zero, including on the
nonzero imaginary axis. Do not replace it with `cmath.log`.

0x01116e00 raises a complex value to a real exponent p:

```
r = sqrt(x*x + y*y)**p
t = p*atan(y/x)
result = r*(cos(t) + i*sin(t))
```

The same uncorrected angle means `(-2+0i)**1` returns `2+0i` through this routine.
Native checks include all four quadrants, six real exponents and the zero-real
division path. The harness supplies numeric Variant powers with x87 arithmetic;
it does not execute or validate the bundled runtime's general coercion behavior.

## Segment transfer matrices

The following functions return `((A,B),(C,D))` in native output order. Parameters
are the values supplied to the internal routine, not UI display values. The
caller-side unit conversions remain unresolved. `k` and `Z` denote the complex
values from arrays at 0x11874c8/0x11874e4 and 0x1187c30/0x1187c4c respectively.
The API calls Z `native_impedance` to avoid assuming its sign convention.
All angles are radians. Pi initialization is `4*atan(1)` at
0x7be5ae–0x7be5cb, stored at 0x1187760.

### Cylinder — 0x01110ea0

Inputs are S, L, eight output pointers, and frequency index (eleven pointers):

```
t = k*L
A = D = cos(t)
B = -i * Z/S * sin(t)
C = -i * S/Z * sin(t)
```

S and Z must be nonzero. Native tests include zero length and zero k. Independent
checks cover identity at zero length, quarter-wave signs, determinant one and
composition of adjacent cylinders.

### Exponential — 0x011116a0

Inputs are S1, S2, L, eight output pointers, and index (twelve pointers).
Exact equal areas dispatch to the cylinder routine. Otherwise:

```
r = S2/S1
a = log(r)/(2*L)
b = complex_sqrt(k*k - a*a)
s = sin(b*L); c = cos(b*L); e = exp(-a*L)
A = r*e*(c - a/b*s)
B = -i*Z/S1 * e*k/b*s
C = -i*S2/Z * e*k/b*s
D = e*(c + a/b*s)
```

The unusual native square-root rule is retained. For S1=.01, S2=.1, L=1 and
k=.1+0i, it produces b=0. Python raises ZeroDivisionError and the isolated native
numeric helper reports a zero divisor. This does not establish what the full
application does: callers may supply a nonzero loss component or another guard.

### Cone — 0x0110f950

The twelve-pointer layout is the same. This routine compares derived radii for
exact equality before dispatching to the cylinder:

```
r1 = sqrt(S1/pi); r2 = sqrt(S2/pi)
t = k*L; t1 = t*r1/(r2-r1); t2 = t*r2/(r2-r1)
s = sin(t); c = cos(t); Q = pi*r1*r2
A = r2/r1*(c-s/t2)
B = -i*Z/Q*s
C = -i*Q/Z*((1+1/(t1*t2))*s-c/t1+c/t2)
D = r1/r2*(c+s/t1)
```

The finite native grid includes expanding, contracting, equal and nearly equal
areas, real k and both signs of imaginary k. Zero k for a noncylindrical cone is
not covered by a limiting substitution in this reconstruction.

### Parabolic — 0x01112b30

Equal areas dispatch to the cylinder. Otherwise define
`slope=(sqrt(S2/pi)-sqrt(S1/pi))/L`. If `abs(slope)<0.007`, dispatch to the cone.
The literal 0.007 comes from the two immediates at 0x1112d98/0x1112da2.
For the remaining branch let s=min(S1,S2), g=max(S1,S2):

```
x = L/(g/s-1); u=k*x; v=k*(x+L)
F01 = J0(u)*Y1(v) - Y0(u)*J1(v)
F00 = J0(u)*Y0(v) - Y0(u)*J0(v)
F11 = J1(u)*Y1(v) - Y1(u)*J1(v)
F10 = J1(u)*Y0(v) - Y1(u)*J0(v)
A = -pi/2 * v*F01
B = -i*pi/(2*g) * Z*v*F00
C = -i*pi*s/2 / Z * v*F11
D = pi*s/(2*g) * v*F10
```

Contracting segments swap A and D. All four Bessel quantities come from the
original approximation below, rather than an external special-function library.
Native comparisons cover both taper directions, both fallbacks, and slopes
immediately below and above the 0.007 threshold. Evidence:
`initial/evidence/parabolic-transfer.asm` and `vb6-numerical/01112b30.c`.

## Complex Bessel approximation — 0x01117470

`hornresp_special.complex_bessel` returns J0, J1, Y0, Y1. Zero input returns
`(1,0,-1e300,-1e300)` exactly. Let r=|z|; for Re(z)<0 the calculation uses w=-z,
otherwise w=z. For r<=12 it uses four series capped at 40 iterations, each
terminating when the magnitude of the added term is less than 1e-15 times the
current sum. H_n is the running harmonic sum:

```
t0_n = t0_(n-1) * (-w*w/4)/(n*n),         t0_0=1
t1_n = t1_(n-1) * (-w*w/4)/(n*(n+1)),     t1_0=1
J0 = sum(t0_n)
J1 = w/2 * sum(t1_n)
R0 = sum(n>=1, H_n*t0_n)
R1 = 1 + sum(n>=1, (2*H_n + 1/(n+1))*t1_n)
g = complex_log(w/2) + 0.577215664901533
Y0 = 2/pi * (g*J0 - R0)
Y1 = 2/pi * (g*J1 - 1/w - w/4*R1)
```

Each series has its own stopping test. For r>12 the native routine instead uses
the four 12-element coefficient tables preserved in `hornresp_special.py`.
Exact bytes and instruction provenance are in `initial/evidence/bessel-coefficients.json`.
It retains 12 terms for r<35, 10 for 35<=r<50 and 8 for r>=50:

```
P_order = 1 + sum(P_order[n] * w**(-2*n))
Q_0 = -1/(8*w) + sum(Q0[n] * w**(-2*n-1))
Q_1 =  3/(8*w) + sum(Q1[n] * w**(-2*n-1))
h = complex_sqrt(2/(pi*w))
t = w - pi*(1/4 + order/2)
J_order = h*(P_order*cos(t) - Q_order*sin(t))
Y_order = h*(P_order*sin(t) + Q_order*cos(t))
```

Powers and square roots use the native conventions documented above. For
Re(z)<0 and Im(z)<0, apply `Y0-=2i*J0; Y1=-(Y1-2i*J1)`. For Im(z)>0, apply
`Y0+=2i*J0; Y1=-(Y1+2i*J1)`. Finally negate J1 for every Re(z)<0 input.
On the negative real axis itself the native code does not adjust Y0 or Y1.
Pure-imaginary nonzero inputs encounter the native log/power division by zero.
The native grid tests the series/asymptotic thresholds, quadrants and axis cases;
it does not establish approximation accuracy over the whole complex plane.

## Load update and paired-value propagation

0x1114a80, 0x1114f20 and 0x11153c0 construct conical, exponential and parabolic
matrices respectively, then update the complex value stored in Variants at
0x118783c/0x1187bc0:

```
load_new = (A*load - B)/(D - C*load)
```

The parabolic wrapper also writes the frequency index to 0x1187318 if both
denominator components are exactly zero, before attempting division. The Python
numeric API raises ZeroDivisionError and does not expose that diagnostic global.

0x1115900, 0x1115e90 and 0x1116420 use those same three matrices and overwrite
two complex input values only after computing both outputs:

```
first_new  = A*first + C*second
second_new = B*first + D*second
```

This is row-vector multiplication in the recovered coefficient order. Physical
labels for the pair await caller tracing. All six original wrappers are included
in the isolated native comparison grid. Evidence: `initial/evidence/segment-wrappers.asm`.

## Outstanding propagation dependencies

All 23 routines in the focused numerical block have readable translations or
direct Python arithmetic counterparts and native numeric comparisons. The
construction of k/Z arrays, input unit conversions, remaining profiles, boundary
loads and the complete application solver remain unfinished.

## One propagation-array preparation path — 0x00aee890–0x00aefa66

`hornresp_losses.propagation_values` reconstructs the prefix that writes k and Z
to element 2 of the four global arrays. It reads frequency at 0x1187320, c at
0x1187024, rho at 0x1187044 and SI density p at 0x1187054. The
material parameter m comes from element 1 of the array at object field +2824;
object word +836 enables this path. The UI identity and units of m are not
yet established. With omega=2*pi*f, the enabled branch is:

```
r3 = complex_sqrt(1 - i*omega*(3.1*p/m))
r2 = complex_sqrt(1 - i*omega*(2.1*p/m))
a = 1 + 0.403/r3
b = 1 - 1/r2
Z = rho*c * conjugate(complex_sqrt(1/(a*b)))
k = omega/c * conjugate(complex_sqrt(a/b))
```

Disabled: `Z=rho*c`, `k=omega/c`, with imaginary parts explicitly zero.
Initialization at 0x7be5d8–0x7be6ca proves c=34400 cm/s and rho=.001205 g/cm³;
the display/SI globals are c*10^-2 at 0x1187034 and rho*10^3 at 0x1187054.
Thus p=1.205 kg/m³ at default settings. See `initial/evidence/air-initialization.asm`.
Native validation executes this prefix and captures its four array writes;
the subsequent COM call and remainder of the function are not executed.
The original inline square-root arithmetic retains x87 intermediates. Python
uses binary64; `native-oracle/rounding-study.json` isolates the resulting weak-loss
cancellation discrepancy. The tested prefix uses relative tolerance 1e-11,
separate from the 2e-12 tolerance of the earlier grids.

Original warned pseudocode remains historical evidence. Use the repaired
snapshots and their receipts for current analysis; warning-free decompilation
still requires instruction-level semantic checks and numerical comparison.

## Real base-10 logarithm and recurrence estimate

`real_log10(x)`, native `0x010b25e0`, evaluates `ln(x)/ln(10)` using two x87
`fldln2` / `fyl2x` sequences. The constant at `0x004013b0` is exactly 10.0;
the denominator is stored as a double before division. Python preserves the
expression rather than substituting a different logarithm algorithm. Positive
inputs from `1e-200` through `1e200` have isolated native comparisons. VB runtime
behavior for nonpositive logarithm arguments has not been validated.

`recurrence_log_estimate(n, x)`, native `0x0112c490`, returns:

```
n = 1 if n <= 0 else n
estimate = 0.5 * log10(6.28*n) - n * log10(1.36*x/n)
return estimate, n
```

The second result preserves the native write through the order argument at
`[ebp+12]`; x is `[ebp+16]`, and `[ebp+8]` is Variant return storage. The
constants are the original rounded doubles 6.28 and 1.36, not replacements by
`2*pi` and `e/2`. The comparison, mutation, two logarithm calls and final
subtraction are at `0x0112c53d`, `0x0112c564`, `0x0112c5d4`, `0x0112c645`,
and `0x0112c67f`. The estimate is called by the search routines at `0x0112b9b0`
and `0x0112beb0`; both searches' error bounds remain pending.
The Python function is named for this numerical role, not an original symbol.
Twenty-four native cases cover positive, fractional, zero and negative orders
and positive x. Evidence: `initial/evidence/log10-recurrence-estimate.asm`.

`recurrence_start_order(x, p)`, native `0x0112b9b0`, uses `a = abs(x)`,
`n0 = floor(1.1*a)+1`, `n1 = n0+5`, and `f(n) = estimate(n,a)-p`.
For up to 20 iterations it computes
`n = n1 - floor((n1-n0) * (1/(1-f(n0)/f(n1))))`, evaluates the new estimate
(including its nonpositive-order mutation), and stops if `abs(n-n1)<1`.
Otherwise it shifts the two preceding points. It returns the last n even if
the iteration limit was reached. The reciprocal followed by multiplication,
floor operation and rounded constants are preserved. There is no added
convergence guarantee or fallback for a singular division.

The loop setup at `0x0112bc21` supplies start 1, end 20 and step 1; its update
is at `0x0112bdb6`. Twenty-four native comparisons cover both input signs,
`abs(x)` from 0.01 to 1000 and decimal targets 3, 8 and 15. The harness supplies
numeric floor and only this fixed loop's runtime-helper behavior, documented in
`initial/evidence/vb-recurrence-helpers.asm`. This does not validate general VB
Variant loop coercion or the special-function algorithms that use the search.

`recurrence_start_for_order(x, n, p)`, native `0x0112beb0`, first computes
`a=abs(x)`, `h=p/2` and `e=estimate(n,a)`, including the write of 1 to a
nonpositive input order. If `e<=h`, it uses `n0=floor(1.1*a)` and target p;
otherwise it uses `n0=n` and target `e+h`. The same 20-step integer secant
search follows, and its result is increased by 10. Evaluating the first seed
can adjust zero to one **before** forming `n1=n0+5`. The Python return pair
contains the result and the adjusted input order.

Sixty native comparisons cover both initial branches, signed x, and negative,
zero and positive requested orders. Evidence is in
`initial/evidence/recurrence-start-for-order.asm`. The native epilogue copies
four words into the output Variant at `0x112c45b` through `0x112c481`; the
intermediate decompiler output omitted that copy. This translation therefore
uses the instructions and native execution, not the pseudocode alone.
Zero x, singular secant divisions and general Variant coercions remain unvalidated.

## Native geometry primitives

`hornresp_geometry.py` transcribes three procedures without the usual VB6 SEH
frame. Their bytes and constants are in `initial/evidence/geometry-primitives.asm`.
`0x10b0bb0` returns a Double in x87 ST(0), not an integer in EAX. It computes
`atan(1)/45 * degrees`; constants at `0x4014d0` and `0x405d98` are exactly 1 and
45. Its sole argument is a pointer to a Double, and `RET 4` removes that pointer.
The native oracle exercises the normal hardware-FPU branch.

`0x10b0a30` takes output storage and pointers to two angles in degrees. Let
`a=degrees_to_radians(first)` and `b=degrees_to_radians(second)`. The 16 output
doubles are the row-major homogeneous matrix

```
cos(b)   sin(a)*sin(b)  -cos(a)*sin(b)  0
0        cos(a)         sin(a)         0
sin(b)  -sin(a)*cos(b)   cos(a)*cos(b)  0
0        0              0             1
```

Using conventional right-handed rotation definitions, this is `Ry(-b) Rx(-a)`.
That identifies the mathematics; the caller's axis labels, viewing convention
and coordinate units are not yet recovered. The function returns the output
pointer in EAX and removes three pointer arguments with `RET 12`.

`0x10b0970` takes output storage, a four-component vector, and a row-major 4x4
matrix. It writes `out[i] = sum(matrix[i][j]*vector[j], j=0..3)` through a local
temporary, then returns the output pointer. It also ends in `RET 12`.

There are 58 new isolated native comparisons: ten angle conversions, all four
rows of six orientation matrices, and 24 matrix/vector cases covering each
row's address stride with nontrivial signed coefficients. Orthogonality and the
homogeneous origin are checked as additional invariants. These agree at the
existing 2e-12 relative / 2e-14 absolute tolerances; extended x87 intermediates
and Python binary64 are not claimed to be bit-identical.

## Stored biquad response

`hornresp_filters.biquad_response`, native `0x01121850`, evaluates one indexed
set of six real coefficients. Numerator arrays are at pointer globals
`0x1188dd0`, `0x1188dec`, `0x1188e08`; denominator arrays are at `0x1188d7c`,
`0x1188d98`, `0x1188db4`. Each entry is a 16-byte numeric Variant. Arguments are
index, internal frequency, real output and imaginary output, all by reference.

With `w=(pi+pi)*internal_frequency/480000` and `q=exp(-i*w)`, the response is
`(b0+b1*q+b2*q*q)/(a0+a1*q+a2*q*q)`. The Python implementation preserves the
native separate sine/cosine sums, multiplication order and real division by
`den.real**2 + den.imag**2`. It does not apply the complex helper's 1e-99
replacement to a zero denominator. The literal 480000 is loaded at
`0x11218e4`; it is not substituted by a presumed audio sample rate. The input's
physical units and the coefficient-generation paths remain pending.

Sixty isolated native cases cover identity, delay and signed general coefficient
sets, positive/zero/negative frequencies, and array indices 0 and 2. They agree
with Python and an independent complex-polynomial evaluation. The native test
uses the hardware-FPU path and numeric runtime replacements. Instruction evidence
is in `initial/evidence/biquad-response.asm`; full filter design and application
chart output are not validated by this primitive.

## Native inverse trigonometry branches

`inverse_sine(x)`, native `0x010b0c00`, uses
`atan(x/sqrt(1-x*x))` when `x<1`, and returns `pi/2` otherwise. The comparison
is against positive 1, not `abs(x)`. Thus inputs above 1 are clamped, while -1
leaves a singular denominator. No symmetric clamp was added.

`inverse_cosine(x)`, native `0x010b0dd0`, returns `pi/2` at zero and otherwise
uses `atan(sqrt(1-x*x)/x)`. There is no negative-x quadrant adjustment: for
`-1<x<0` the result is `acos(x)-pi`, and the -1 endpoint gives zero. These
branches reproduce the binary rather than replacing them with library asin/acos.

Twenty-three native cases cover signed interior inputs, both cosine endpoints,
the sine upper endpoint and its above-one branch. Instruction evidence is in
`initial/evidence/inverse-trigonometry.asm`. Python raises on the sine's -1
division and on invalid square roots; full VB runtime error behavior and caller
domain guards are not established by these numeric tests.

## Real Bessel J1 approximation

`hornresp_special.real_bessel_j1`, native `0x010b0fa0`–`0x010b18ca`,
is a separate real approximation from the complex Bessel routine. The caller
`0x0111b8f0` uses it in the piston-pattern expression `abs(2*J1(u)/u)`.
The native function takes an output Variant and a numeric input Variant,
returns the output pointer in EAX, and removes eight argument bytes.

For `abs(x)<8`, it evaluates `x*P(x*x)/Q(x*x)` using the coefficients and
nested operations retained in Python. At and above 8 it uses `z=8/abs(x)`,
`y=z*z`, and `t=abs(x)-2.356194491`, then evaluates
`sgn(x)*sqrt(0.636619772/abs(x))*(P(y)*cos(t)-Q(y)*(sin(t)*z))`.
The decimal constants are copied from native binary64 immediates; they are
not replaced by higher-precision pi-derived constants or a library J1.

Instruction evidence is `initial/evidence/real-bessel-j1.asm`. Twenty-six
native comparisons cover zero, signed inputs, a J1 root, immediate binary64
neighbors of the branch at 8, and magnitudes through 1000. Odd symmetry and
the small-argument limit are also checked. Full directivity integration and
caller unit conversion remain pending.

## Cosine and piston directivity

`hornresp_directivity` transcribes complete numeric routines `0x0111b4a0`
(cosine) and `0x0111b8f0` (piston). Both fill a zero-indexed angular pattern,
write a unit flag of 1, and return an angle-dependent level correction through
an output Variant. The readable functions return the pattern and correction.
Evidence is `initial/evidence/directivity-patterns.asm`.

Both set `pattern[0]=1`. At integer degree `i`, the cosine routine stores
`min(1,abs(cos((i/180)*pi)))`. The piston routine selects the area global
`0x1187950` or `0x1188534` using the nonzero flag at `0x1187728`, computes
`r=sqrt(area/pi)` and `ka=r*((2*pi*frequency)/c)`, then stores
`min(1,abs(2*real_bessel_j1(u)/u))` with `u=ka*sin((i/180)*pi)`.
The native division at u=0 has no special limiting branch. Python therefore
does not silently replace the zero-frequency case with a unity pattern.

For maximum degree M and integer step h, the native summation starts at degree
1, not h: `T=sum(sin(i*pi/180)*(pattern[i]/pattern[0])**2, i=1,1+h,...<=M)`.
The cosine index is `10*log10((360/h)/(2*pi*T))`; the piston index uses `pi*T`
instead. Piston radiation mode 4 replaces that index with `10*log10(1+ka*ka)`.
Both then add `20*log10(pattern[selected_angle]/pattern[0])`. The executable's
rounded log implementation is retained.

Thirty-six native comparisons check 90/180-degree limits, integration steps
1/3/5, selected angles 0/30/60, both area selectors, modes 0/4 and frequencies
20/1000/10000. Each checks the final correction, unit flag and six pattern
entries. The fixtures use the proven native cm/s sound speed and cm² areas;
frequency is in Hz. The two area selectors' distinct UI meanings, grid
configuration and general Variant coercion remain pending. Python
requires an in-range angle and positive step; singular logarithms/divisions
raise Python exceptions rather than emulating the complete VB error path.

## Scaled Struve approximation

`hornresp_special.scaled_struve_h1`, native `0x010b18d0`–`0x010b25de`,
computes the scaled Struve expression x*H1(x) used by the radiation reactance
caller at `0x010d78c0`. The native test is `x<=20`, without absolute value.
For that branch, t starts at 1, the sum at 0, and each iteration updates
`t=-t*x*x/(4*n*n-1)` for n=1..60. It stops when
`abs(t)<abs(sum)*1e-12` and returns `x*sum*(-2/pi)`.

Above 20, t and the sum start at 1; the recurrence becomes
`t=-t*(4*n*n-1)/(x*x)`. The maximum order is `floor(x/2)` through x=50,
then 25. The same relative stopping test applies. Rounded polynomials in
`(4/x)**2`, retained in Python, form the oscillatory part with phase `x-3*pi/4`.
The final result includes `(2/pi)*(1+sum/(x*x))`, then multiplication by x.
The coefficient precision and multiplication order follow the supplied bytes.

Evidence is `initial/evidence/scaled-struve-h1.asm`. Eighteen native cases
cover zero, small signed inputs, the immediate neighbors of 20 and 50, and
positive arguments through 1000. The small-argument x-cubed coefficient is
checked separately. Negative arguments of large magnitude and full runtime
exception behavior are outside this grid.

## Piston radiation impedance

`hornresp_radiation.piston_radiation_impedance`, native `0x010d78c0`–`0x010d806c`,
accepts two numeric arguments, represented as area A and space factor F. It
computes `r=sqrt((2*A/F)/pi)` and `x=r*(2*k)` using the wavenumber global
`0x11874a8`. The native centimetre/gram system requires A in cm² and k in
cm⁻¹. F is dimensionless; its UI binding remains to be established.

For x<10, J1 starts with t=sum=x/2 and n=2. Each subsequent term is
`t=-t*x*x/(n*(n+2))`, then n increases by 2. The scaled H1 series starts with
t=sum=x**3/3 and n=3, uses the same recurrence, and multiplies the final sum
by 2/pi. Both loops stop at an absolute term threshold of 1e-12, with no
native iteration cap. At x>=10, the function calls the separate real J1 and
scaled Struve approximations described above.

With ka=k*r, the output is
`(rho*c/A) * ((1-J1(x)/ka) + i*(scaled_H1(x)/(2*ka*ka)))`.
The two native Variant globals are `0x118783c` (real) and `0x1187bc0`
(imaginary); c and rho come from `0x1187024` and `0x1187044`. Their proven
defaults are 34400 cm/s and .001205 g/cm³. Thus the result is in
g/(cm⁴*s); multiply by 1e5 for SI acoustic impedance in Pa*s/m³.

Twenty-seven isolated native cases cover three A/F combinations (areas 100/800/2000 cm²) and arguments
from 0.01 to 100, including both sides of the x=10 dispatch. Real and imaginary
components are compared independently at the existing tolerances. Evidence is
`initial/evidence/piston-radiation-impedance.asm`. Python raises OverflowError on a nonfinite series term to avoid an endless
loop; this is not a claim about the exact VB exception. Full runtime errors,
nonphysical inputs, caller units and application chart output remain outside
this gate.

## Driver calculator: statically traced, runtime rounding pending

Object metadata identifies `0x005cfda0` and `0x005d1130` as methods of
`frmCalcDriver`. Their complete instruction bodies are retained in
`initial/evidence/driver-calculator.asm`. The following field meanings are
inferred from the equations; the UI bindings and formatter behavior still need
independent validation. These methods are not yet included in the Python/native
comparison count.

The forward method uses fields +216 (Sd), +184 (Re), +92 (Fs), +232 (Vas),
+132 (Qes) and +152 (Qms). With native c in cm/s and rho in g/cm³, it computes
`Craw = Vas*1e6/(rho*c*c*Sd*Sd)`. It then calls the runtime formatter with
`"0.00E+00"` and stores its result in the compliance field +72. Subsequent
numeric operations use that formatted value C, not Craw. This intermediate
three-significant-digit conversion must not be removed in a faithful port.

With omega=2*pi*Fs and k=omega/c, it calls the piston radiation routine with
Sd and space factor 2. It obtains `Mair = Sd*Sd*Im(Z)/omega` in grams,
`Mms = 1/(omega*omega*C*1e-3)` in grams, and `Mmd=Mms-Mair` in field +112.
It computes `Bl=sqrt(Re/(omega*C*Qes))` in field +52 and
`Rms=1/(omega*C*Qms)` in field +200. Output Mmd, Bl and Rms are rounded to two
decimals; compliance is emitted using the same scientific formatter. The
quality-factor combination is `Qts=Qes*Qms/(Qes+Qms)`.

The inverse method first converts area to m² and Mmd to kg. Its resonance
search starts with lower bound zero and upper bound
`1/(2*pi*sqrt(Cms*Mmd))`. Each iteration uses the midpoint frequency and
k=omega/c_SI. It calls the same radiation helper using the SI area and k but
then explicitly cancels the helper's cgs rho*c/area scale. Thus the shared
helper is also used as a dimensionless reactance generator; do not introduce
an implicit area conversion inside it.

For that midpoint, the inverse method computes air mass as
`rho_SI*c_SI*area_SI*normalized_reactance/omega` and compares
`Mmd+Mair-1/(omega*omega*Cms)` with zero. A negative residual replaces the
lower bound; otherwise the upper bound is replaced. It stops when the bound
separation is less than 1e-4 Hz. It retains the last tested midpoint for the
following calculations, without an additional final midpoint step.

The inverse outputs use `Vas_m3=rho_SI*c_SI*c_SI*area_SI*area_SI*Cms`,
`Qes=Re/(Bl*Bl)/(omega*Cms)` and `Qms=1/(omega*Cms*Rms)`. Qes and Qms are
rounded to three decimals before Qts is calculated. Final display rounding,
locale-dependent Variant formatting, numeric coercion and the native error
bounds remain pending; substituting Python formatting has not been validated.

## Infinite conical, exponential and parabolic loads

`hornresp_radiation` now includes the native load generators at
`0x10c6a50`–`0x10c6e0d`, `0x10c6e10`–`0x10c70b4`, and
`0x10f58d0`–`0x10f5d73`. All return the two Variant globals at `0x118783c`
and `0x1187bc0`. Inputs are the two areas and length; k, c and rho are the
same native globals used by the piston load. With cm², cm, cm⁻¹, cm/s and
g/cm³ inputs, their impedance unit is g/(cm⁴*s).

For the cone, let r1=sqrt(S1/pi), r2=sqrt(S2/pi). Equal computed radii give
Z=rho*c/S1. Otherwise x=L*r1/(r2-r1), t=k*x and
`Z=(rho*c/S1)*(t²/(1+t²) + i*t/(1+t²))`.
The equality test is on the computed radii, not the original areas.

For the exponential profile, m=ln(S2/S1)/(2L), q=k²-m².
At q>=0, `Z=(rho*c/S1)*(sqrt(q)/k + i*m/k)`.
At q<0, `Z=i*(rho*c/S1)*(m-sqrt(-q))/k`.
The subtractive expression below cutoff is retained, including cancellation
at very small k and its behavior for negative m. There is no zero-k fallback.

For the parabolic profile, equal areas again give rho*c/S1. Otherwise
x=k*L/(S2/S1-1), D=J1(x)²+Y1(x)² and
`Z=(rho*c/S1)*(2/(pi*x*D) + i*(J0(x)*J1(x)+Y0(x)*Y1(x))/D)`.
This uses the separate real Bessel approximations, not the complex kernel.
The native comparison grid covers widening and equal-area parabolic profiles;
narrowing profiles would give negative Y arguments and are not validated here.

Evidence: `initial/evidence/infinite-horn-loads.asm`, its direct-call inventory
`infinite-horn-load-callers.json`, and `real-bessel-j0-y0-y1.asm`.
The conical/exponential grid contains 38 native cases; the parabolic grid has
16. They include the exponential cutoff neighborhood, narrowing cones and
exponentials, and the parabolic Bessel branch boundary. Caller-side choice
of infinite versus finite termination and all UI mode bindings remain pending.

## Separate real Bessel approximations

`real_bessel_j0`, `real_bessel_y0`, and `real_bessel_y1` are recovered from
`0x10f7570`–`0x10f7e23`, `0x10f7e30`–`0x10f8759`, and
`0x10f8760`–`0x10f913d`. Their explicit polynomial coefficients are retained
in `hornresp_special.py`; all coefficient magnitudes were checked against
paired immediate stores in the native bodies. Evidence is
`initial/evidence/real-bessel-j0-y0-y1.asm`.

J0 compares abs(x) with 8. Its lower branch is a rational polynomial in x²;
its upper branch is sqrt(0.636619772/abs(x)) times a cosine/sine combination
with phase abs(x)-0.785398164. It is even, including the asymptotic branch.
Y0 and Y1 compare x itself with 8. Their lower branches add respectively
`0.636619772*J0(x)*ln(x)` and
`0.636619772*(J1(x)*ln(x)-1/x)` to their rational polynomials.
Their upper branches use phases x-0.785398164 and x-2.356194491.
These rounded constants are intentional. In particular, J0(0) is the native
rational ratio 57568490574/57568490411, not exactly one.

Forty-one native cases cover the immediate neighbors of 8, small positive
arguments, a J0 root, arguments through 1000, and signed J0 inputs.
Y functions have only positive-argument validation; Python domain exceptions
are not a reconstruction of VB6 runtime error dispatch.

## Lossless transfer matrices and finite load updates

The real-wavenumber implementations are separate native procedures:
cylinder `0x10ca1e0`–`0x10ca3af`, cone `0x10c9c40`–`0x10ca1e0`,
exponential `0x10ca3b0`–`0x10cac8c`, and parabolic
`0x10f67f0`–`0x10f7282`. They return A, Im(B), Im(C), D as four numeric
Variants. A and D are real; B and C are imaginary. Characteristic impedance
is rho*c from the native globals. The cylinder/cone equations agree with the
already recovered matrix functions, which are reused. The exponential and
parabolic real paths have separate Python functions because their branch
behavior and approximation coefficients differ from the complex paths.

For the exponential profile, m=ln(S2/S1)/(2L), a=mL, E=exp(-a),
q=sqrt(abs(k²-m²)). Above cutoff set s=sin(qL), c0=cos(qL); below cutoff
use `(exp(qL)-exp(-qL))/2` and `(exp(qL)+exp(-qL))/2`.
For k!=abs(m), define
`A0=E*(c0-m*s/q)`, `B0=E*k*s/q`, `D0=E*(c0+m*s/q)`.
At exact cutoff the native code instead uses
`A0=E*(1-a)`, `B0=E*a`, `D0=E*(1+a)`.
The signed a in B0 is retained even for a narrowing horn. Then
`A=(S2/S1)*A0`, `B=-i*rho*c/S1*B0`,
`C=-i*S2/(rho*c)*B0`, `D=D0`.
Equal areas dispatch directly to the cylinder.

The lossless parabolic path uses the cross-products described for the complex
parabolic matrix, but evaluates the real J0/J1/Y0/Y1 functions and has no
small-slope conical fallback. It sorts the areas before evaluating positive
Bessel arguments and exchanges A and D for a narrowing segment. Equal areas
dispatch to the cylinder. Its rounded Bessel approximations do not establish
an exact symbolic determinant identity.

The finite load wrappers at `0x10bfcd0`, `0x10c0550`, and `0x10f55e0`
use those cone/exponential/parabolic matrices and the common update
`Zin=(A*Zload-B)/(D-C*Zload)`. Existing `transform_impedance` is reused.
The native wrappers' real and imaginary outputs are compared separately.
Evidence is `lossless-transfer.asm` and
`lossless-parabolic-and-load-updates.asm`.

The grid has 45 cylinder/cone/exponential matrix cases (including exact
cutoff), 12 parabolic matrices, and 108 finite load updates. It covers widening,
narrowing, equal areas and a shallow parabolic flare, with zero, reactive and
complex terminal loads. These are isolated arithmetic checks; caller mode
selection, loss-array preparation and chart output remain separate work.

## Quadrant-corrected complex phase

`hornresp_math.complex_phase`, native `0x10ee450`–`0x10ee6e1`, is distinct
from the complex-logarithm helper. For real part R and imaginary part I it uses:

- R<0 and I=0: pi, including a negative-zero imaginary input.
- R=0: Sgn(I)*pi/2, giving zero at the origin.
- Otherwise: atan(I/R), plus Sgn(I)*pi when R<0.

The ratio and explicit branches are retained rather than replacing them with
atan2. The filter cascade at `0x111c020` calls this routine after multiplying
its active complex filter responses. Evidence is `complex-phase.asm`.
Thirty-six native cases cover all quadrants, positive/negative zero, both
axes and small signed imaginary components. Full phase unwrapping and group
delay evaluation are separate unrecovered caller paths.

## Real gamma approximation

`hornresp_special.real_gamma`, native `0x112af00`–`0x112b9ac`, supplies the
fractional-order Bessel calculation at `0x1128100`. It builds a 26-coefficient
reciprocal-gamma polynomial. The first coefficient is integer one; exact bits
and native immediate stores for the remaining 25 are in
`initial/evidence/gamma-coefficients.json`. Complete instructions are in
`real-gamma.asm`.

For positive integer x it multiplies integers 2 through x-1. For nonpositive
integer x it returns the finite sentinel 10^300. Otherwise, when abs(x)>1,
it sets a=abs(x), n=floor(a), P=product(a-j, j=1..n), and z=a-n.
For abs(x)<=1, z=x and P=1. It evaluates the coefficient polynomial G(z)
by Horner's rule and computes 1/(z*G(z)). For abs(x)>1 it multiplies by P;
if x<0 it finally replaces that value g with `-pi/(x*g*sin(pi*x))`.
Negative noninteger inputs between -1 and zero use the direct polynomial,
without the reflection step.

Twenty-four native cases cover signed integers, poles, small signed inputs,
fractional values and positive integers through 100. Selected positive cases
also agree with Python's independent gamma implementation. Runtime overflow,
coercion and arbitrarily large arguments are not validated.

## Fractional-order real Bessel sequence

`real_bessel_sequence(order, x)`, native `0x1128100`–`0x112aef8`, computes
J and Y arrays at orders f, f+1, ..., f+n, where n=floor(order) and
f=order-n. The supplied caller uses nonnegative order. The native function
always writes its first two entries outside the tiny-x branch, even when n=0;
the Python result therefore has at least two elements. Newly allocated array
entries start at zero.

For x<10^-100, including negative x, it writes J=0 and Y=-10^300 for indices
0 through n, then sets J[0]=1 if f=0. No other entries are written.
For x<=12, the initial J values at nu=f and f+1 use a 40-term maximum series:
`t0=1`, `tj=(-0.25*t[j-1]*x²)/(j*(j+nu))`,
`Jnu=((x/2)^nu/Gamma(nu+1))*sum(tj)`.
A relative term threshold of 10^-15 can terminate this series early.

For x>12, the initial J and Y values use separate P/Q asymptotic recurrences
at phase `x-(nu/2+1/4)*pi`, scaled by `sqrt(0.6366197723675801/x)`.
The rounded 2/pi constant is preserved. The recurrence uses 11 terms below
35, 10 at x>=35, and 8 at x>=50; the full factors are explicit in Python.

When 2<=n<=floor(0.9*x), J uses forward recurrence
`J[j]=2*(j+f-1)/x*J[j-1]-J[j-2]`.
Otherwise n>=2 uses the recovered starting-order searches with decimal
parameters 200 and 15, seeds 0 and 10^-100, and downward recurrence. It
normalizes using whichever initial J value has larger magnitude. If the first
search returns less than n, the native code reduces its local n; entries above
that reduced range remain zero. The Python arrays preserve those untouched
entries rather than filling them with a different algorithm.

At x<=12 and nonzero f, Y uses negative-order series and
`Ynu=(Jnu*cos(pi*nu)-J[-nu])/sin(pi*nu)`.
For f=0 it uses the separate 30-term harmonic-number expansions with
`ln(x/2)+0.577215664901533`. Higher Y orders always use forward recurrence.
Evidence is `real-bessel-sequence.asm`. The fixed-array oracle implements only
the exercised one-dimensional numeric indexing; import wrapper instructions
are retained in `vb-index-helpers.asm` and `vb-index-dispatch-prefix.asm`.

The grid contains 107 native cases: integer/fractional orders through 50.5,
tiny arguments, series/asymptotic boundaries, both recurrence directions,
truncated ranges, and the negative-x sentinel branch. Independent half-order
sine/cosine identities are checked as well.
At order=.3 and x immediately below 12, native x87 double-rounding of x*x
amplifies to a maximum relative output difference of 6.583e-12. Replacing only
that square in an in-memory copy of the translation reproduces all native
outputs exactly. `native-oracle/bessel-sequence-rounding.json` records the
inputs, both squares and both outputs. That one boundary test uses relative
1e-11; all other sequence cases retain 2e-12. Absolute tolerance stays 2e-14.

## Infinite power-law profile load

`infinite_power_law_impedance`, native `0x112c740`–`0x112d0cf`, uses the
fractional-order sequence above. With exponent p, its geometry gives
`origin=L/((S2/S1)^(1/p)-1)`, consistent with an area profile
`S(z)=S1*(1+z/origin)^p`. This mathematical interpretation is an inference
from the geometry; the UI profile/parameter binding remains pending.
Set v=abs((p-1)/2), n=floor(v), and x=abs(k*origin).
J and Y below are the sequence values at index n, hence at order v.

For p<0, the adjacent values come from a second sequence at order v+1.
For p>0, they come from index n-1 of the original sequence. Native code swaps
J/Y roles for noninteger v in the negative-p branch; both subsequent sums
are symmetric under that simultaneous swap, so Python omits the swap.
With r=2v/x and adjacent values Ja, Ya:
`D=(r*J-Ja)^2+(r*Y-Ya)^2`,
`R=(2/(pi*x))/D`, and
`X=(r*(J²+Y²)-(J*Ja+Y*Ya))/D`.
The result is `(rho*c/S1)*(R+i*X)` in the native cm/gram units.

Positive p below three would make the native previous-order index negative.
The Python API rejects that unsupported case instead of silently using
Python's negative-index wraparound. p=0, equal areas and x=0 are singular
in these expressions; no new fallback is added. The grid covers negative
and positive exponents, integral/fractional Bessel orders, and widening and
narrowing profiles. Evidence is `infinite-power-law-load.asm`.
Direct-call locations for the new loads, matrices, phase, gamma and Bessel
sequence are retained in `lossless-and-phase-callers.json`.


## Finite Bessel / power-law horn (0x112d3c0)

`lossless_power_law_transfer` restores the real matrix at `0x112d3c0..0x112e6af`.
The native exponent is the numeric Variant at `0x1187330`. With sorted areas
`s=min(S1,S2)`, `t=max(S1,S2)`, define

```
x0 = L / ((t/s)**(1/p) - 1)
x1 = x0 + L
v_signed = (p-1)/2
v = abs(v_signed); n = floor(v)
scale = (x1/x0)**v_signed
u = k*x0; w = k*x1
```

At each argument obtain J_v and Y_v from the recovered fractional-order
sequence. For p>0 obtain the adjacent order v+1 from a separate sequence call.
For p<0 use absolute arguments and the preceding array entries (order v-1).
In that negative-exponent branch, noninteger v swaps the J and Y columns;
the swap must be retained because it changes the signs of the cross products.
Use suffixes a/b for the two positions and primes for the adjacent values:

```
Q01 = Ja*Yb' - Ya*Jb'
Q00 = Ja*Yb  - Ya*Jb
Q11 = Ja'*Yb' - Ya'*Jb'
Q10 = Ja'*Yb  - Ya'*Jb
A = (-pi/2*w)*Q01
B = -i*((rho*c/t*pi/2)*w)*Q00
C = -i*((s/(rho*c)*pi/2)*w)*Q11
D = ((s/t*pi/2)*w)*Q10
```

Swap A and D if S1>S2; multiply all four entries by `scale`.
There is no equal-area or p=0 fallback in this body. For -1<p<0 the native
previous-order access has a negative index; Python rejects that domain explicitly.
This differs from the infinite-load routine's index restriction and is not a
claim about the UI's accepted input domain.

The original wrappers at `0x112d0d0..0x112d3bf` and
`0x112e6b0..0x112e98f` agree with the existing `transform_impedance` and
`propagate_pair` functions. No duplicate Python wrappers are needed.
Native tests cover 80 matrices (both area directions, ten signed/fractional
exponents and four wavenumbers), 56 finite-load updates and 14 pair propagations.
The determinant is independently checked against one. At p=2 the matrix also
agrees with the conical formula; this independent comparison allows 1e-11
relative / 1e-12 absolute error because the Bessel and trigonometric approximations
differ (observed small diagonal difference 1.84e-13). Native parity retains the
ordinary 2e-12 relative / 2e-14 absolute tolerance.
Raw instructions are in `initial/evidence/finite-power-law.asm`; direct callers
are in `initial/evidence/lossless-and-phase-callers.json`.

### Caller selection evidence

In the load dispatcher `0x10c0d20`, the profile label `frmMain.lblHp(6)` is
compared with the UTF-16 literal `Bes` at `0x4586e0`. In that branch,
`frmMain.txtHp(11)` is converted by `__vbaR8Str` and stored at `0x1187330`.
The supplied object/control metadata proves those control names and accessors
(form global `0x11890b4`, getter slots 840 and 820 respectively).
This establishes the Bessel-profile binding for the recovered power-law functions.

Special values dispatch separately: p=0 uses the cylindrical finite load,
p=1 the parabolic load, p=2 the conical load, and p=99999 the exponential path
subject to the existing mode flag. The general finite power-law branch additionally
requires `abs(p)<50` and the converted `txtHp(3)` value below 45. The control's
physical meaning and all fallback branches are not yet established. An earlier
branch tests whether the first three characters of `txtHp(0)` convert equal to
zero; it selects infinite loads, with p=0/2 using cone, p=1 parabolic and other
non-99999 values using the fractional-order load. This is static dispatch evidence,
not a validated reconstruction of VB6 string coercion or the full UI.


## Linkwitz circuit response (0x11846f0)

`linkwitz_circuit_response` returns linear amplitude and phase in radians.
It consumes frequency and six component globals, in SI component units:

| Python component | Native Variant |
|---|---|
| C1 | 0x1188b58 |
| C2 | 0x1188b68 |
| C3 | 0x1188b78 |
| R1 | 0x1188be8 |
| R2 | 0x1188bf8 |
| R3 | 0x1188c08 |

`frmLinkwitz` method 0 (`0x796380`, method thunk `0x419339`) edits C2 through
`txtInputC2` and multiplies its microfarad value by 10^-6 before computing the
other components. `frmFilter` method 155 (`0x6ed610`) initializes it to
0.047*10^-6. Component design and VB6 decimal rounding remain separate work.
The original help at lines 1068–1088 identifies the Linkwitz transform,
its default C2, and natural/target resonance and Q parameters.

With w=2*pi*f, the native expression is:

```
Nr = 1 - w*w*C1*C2*R1**2
Dr = 1 - w*w*C2*C3*R3**2
Ni = w*C2*(R2 + 2*R1)
Di = w*C2*(R2 + 2*R3)
M = (R3/R1) * sqrt(Nr**2+Ni**2)/sqrt(Dr**2+Di**2)
    * sqrt(4+(w*R3*C3)**2)/sqrt(4+(w*C1*R1)**2)
phase = -(atan(w*C3*R3/4) - atan(w*C1*R1/4)
          + atan(Ni/Nr) - atan(Di/Dr))
```

Before the two phase divisions, exactly zero Nr or Dr is replaced by 10^-99.
The magnitude uses the original zero. Retain the native factor four in the
first two phase denominators and uncorrected atan ratios: substituting atan2
or deriving phase from an assumed circuit transfer function changes behavior.
The Python evaluation order follows the Variant temporaries.

There are 52 native comparisons across four component sets, signed/zero and
large frequencies, and neighboring representable values around both quadratic
zero crossings. A symmetric circuit independently returns unit amplitude and
zero phase. Instructions: `initial/evidence/linkwitz-circuit-response.asm`.

## Six-band equalizer (0x111c020)

`equalizer_response` consumes six `(kind, enabling_value, numerator, denominator)`
records and an optional already-evaluated Linkwitz `(amplitude, phase)` pair.
The native settings array pointer is at `0x1188a24`; band n (1–6) reads kind
from Variant index 4*n and its enabling value from index 4*n-3. The six
coefficient-array pointers are those of `biquad_response`.

A band is unity if kind>-7 or its enabling value equals zero. Band 1 also
bypasses its biquad unconditionally when kind=-16. Other kinds, including
negative enabling values, take the existing biquad path. The six complex
responses are multiplied in order; the result uses explicit sqrt(real²+imag²)
and the recovered quadrant-corrected `complex_phase`.

When band 1 has kind=-16, its enabling value is positive and the native Boolean
at `0x1188b54` is true, the native code calls `0x11846f0`. It multiplies the final
amplitude by that Linkwitz amplitude and adds the Linkwitz phase without
rewrapping. The Python caller represents the enabled correction by supplying
that pair; omitting it represents the disabled case.

There are 344 native comparisons: all 64 combinations of type-based bypasses
at four frequencies, all 64 combinations of zero-value bypasses, and 24 cases
covering first-band kinds -16/-8/-7/-6, negative/zero/positive enabling values
and both Linkwitz states. The fixture stores six distinct coefficient sets,
uses the original complete procedure, and provides only its two fixed numeric
arrays, numeric Boolean operations and by-reference integer loop index.
Kind labels, coefficient design, UI coercion and settings persistence remain
unrecovered. Instructions: `initial/evidence/equalizer-cascade.asm`.


## Default Linkwitz component design (0x6ed610)

`linkwitz_components` restores the arithmetic core of `frmFilter` method 155.
The natural resonance and Q are globals `0x1188b98` and `0x1188bd8`; target
values are copied from the first-band frequency/Q arrays (object offsets 1076
and 1132, Variant index 1) into `0x1188b88` and `0x1188bc8`.
The full native method first skips work for an exactly zero target frequency,
then rounds the natural frequency to one decimal and natural Q to two decimals.
The Python core takes these already-rounded values; it does not claim VB6
rounding or the caller's unchanged-state behavior on a zero target.

For natural values fo, Qo and target values fp, Qp:

```
r = fo/fp
q = Qo/Qp
gain_dB = 40 * ln(r)/ln(10)
k = (r-q)/(q-fp/fo)
C2 = 0.047 * 10**-6
h = (2*Qo)*(1+k)
R1 = 1/((2*pi*fo*C2)*h)
R2 = 2*k*R1
R3 = R1*r**2
C1 = C2*h**2
C3 = C1*(fp/fo)**2
```

The formulas use the native grouping shown in Python. Singular designs retain
their divisions; the help requires positive k for an applicable circuit, but
this numerical core does not silently clamp a negative value.
Sixteen original-procedure calls match all six components, gain and k, including
fractional natural frequency and Q and target frequencies above/below natural.
The fixture accepts only exact integer/half-integer natural frequencies and
integer/quarter-integer Q, so the original decimal-round calls cannot change
them. It rejects other inputs rather than implementing unverified VB6 rounding.
The component-derived response at zero frequency independently equals (fo/fp)^2.
Raw instructions: `initial/evidence/linkwitz-component-setup.asm`.

## Biquad coefficient design (0x9bd180)

`biquad_coefficients` transcribes the six-band coefficient writer. It returns
unnormalized numerator and denominator triples. With frequency f, shape Q and
gain G in dB, the original computes:

```
A = sqrt(10**(G/20))
w = 2*pi*f/480000
alpha = sin(w)/(2*Q)
beta = sqrt(A)/Q
```

The implementation retains the original peak, low/high shelf and low/high
pass coefficient expressions and operation order. The peak numerator is
`(1+alpha*A, -2*cos(w), 1-alpha*A)` and its denominator is
`(1+alpha/A, -2*cos(w), 1-alpha/A)`. Shelves use `beta*sin(w)`.
The denominator leading coefficient is not divided out before storage.
The 480000 constant occurs in both this design path and the original evaluator;
its presence is verified, without inferring a hardware sample rate.

The numeric kind groups end in 1/2/3/4/5. Groups -1/-11/-21/-31 select peak;
-2/-12/-22/-32 low shelf; -3/-13/-23/-33 high shelf;
-4/-14/-24/-34 low pass. The high-pass tests are **-5/-15/-25/+35**.
The final positive 35 is an original comparison, not a corrected typo.
Other values leave stored coefficients unchanged, represented by `None`.
The intermediate calculations occur before this dispatch, so Q=0 remains a
division error even for an unknown kind. Separate UI writers select by strings;
this numeric-kind quirk is not asserted to apply to every writer.

Native operations 62/63 execute the entire writer and writer-then-evaluator.
There are 138 coefficient cases and 135 composed response cases. Unknown kinds
are checked against six distinct preexisting coefficient sentinels. The fixture
supplies nine local numeric arrays and captures the immutable caption pointer;
it does not emulate UI text handling. Instructions: `initial/evidence/biquad-coefficient-writer.asm`.

## Active crossover (0x111c790; coefficient initializer 0x6ad620)

`active_filter_response` returns linear amplitude and radians. Disabled filters
and two zero cutoffs return `(1,0)`. Each zero cutoff bypasses its section.
`ACTIVE_FILTER_POLYNOMIALS` contains the **literal rounded values written by the
executable**, not recomputed textbook coefficients. Native operation 65 runs
the initializer and compares every coefficient exactly, including unused zeros.

For modes 1/3, P is the initialized polynomial evaluated at -j*fc/f for a high
pass and +j*f/fc for a low pass. Multiply the enabled P values and return
`(1/abs(P), -phase(P))`. Mode 2 uses half the requested order, then squares the
combined polynomial. Mode 3 selects table column 1 only when one section is
enabled: with both sections enabled it selects column 0. This is native
behavior, preserved and tested with unequal high/low orders.

Modes 4/5 use Q. An input exactly equal to 0.7 is replaced by 1/sqrt(2), while
its adjacent floating-point value is not. For x=f/fc, D=1-x*x+j*x/Q,
the low pass is 1/D and the high pass is -x*x/D. Mode 5 squares each response.
Multiply the enabled responses and return magnitude and phase. UI mode names,
input coercion and rejection of out-of-table orders remain separate concerns.

Operation 64 covers all initialized orders, every cutoff-bypass combination,
unequal high/low orders, Q substitutions and disabled mode: 691 native calls.
Instructions: `initial/evidence/active-filter-response.asm` and
`initial/evidence/active-filter-initializer.asm`.

## Passive ladder (0x1121f10)

`passive_filter_response` consumes four `(S_or_P,R,C,L)` branches. R is ohm,
C is microfarad and L is millihenry. S/P selects series/parallel wiring **inside
each branch**; the ladder positions are series, shunt, series, shunt.
For omega=2*pi*f, omitted zero-valued components contribute zero impedance in
series or zero admittance in parallel. Series Z=R+j*omega*L/1000- j/(omega*C/1e6).
Parallel Z is the reciprocal of `1/R+j*omega*C/1e6-j/(omega*L/1000)`, omitting
each zero-valued term before division. A branch whose raw R+C+L sum is zero is
bypassed, preserving the native test.

For load ZL and computed branch impedances Z1..Z4:

```
Zo = Z4 || ZL
Zb = Z3 + Zo
Za = Z2 || Zb
Zi = Z1 + Za
H = Zi/(Zi+Rs) * Za/Zi * Zo/Zb
```

Bypassed shunts leave their load unchanged; bypassed series branches add zero.
The result includes abs(H), phase(H), and Zi excluding source resistance Rs.
Original input voltage cancels in H; its fixture uses nonzero voltage.
Operation 66 executes the complete routine: 936 cases cover all 16 internal
connection combinations, all 16 branch enable masks, individual missing R/C/L
components, complex loads and source resistance. Both magnitude and phase,
plus both input impedance components, use the ordinary native tolerances.
Instructions: `initial/evidence/passive-filter-ladder.asm`.

## Le Cleac'h passive network (0x1124680)

This is a separate filter network, unrelated to the horn profile generator.
`le_cleach_filter_response` accepts the twelve native component slots 13..24:
`(R13,C14,C15,L16,R17,C18,R19,C20,L21,R22,C23,L24)` in ohm/uF/mH.
The network contains series C14; shunt R13+L16; series C15+(R17||C18);
and two output shunts, each series RLC (slots19..21 and22..24).

The original enables the R13/L16 shunt when **C14+L16 != 0**, ignoring R13
in that condition. Zero R17/C18 components are omitted, not shorted. The
two series RLC output shunts use their raw component-sum bypass conditions.
The voltage divisions and input-impedance return follow the passive ladder
above. Operation 67 checks 312 original executions: all components, no
components, each component alone and each component individually omitted,
three frequencies, two loads and two source resistances.
Instructions: `initial/evidence/le-cleach-passive-filter.asm`.

## Group-delay differencing (0x10ee6f0)

`hornresp_phase.group_delay` restores the original two-sample calculation.
For input frequency f and native scale s (initialized to 10 in 0x7be030),
the exact sampling sequence is `flo=f-(s*.1)/10`, then `fhi=flo+(s*.2)/10`.
The original leaves its frequency global at fhi. The Python callback is invoked
at the same two frequencies, preserving that floating-point operation order.

Each solver call supplies display phase in degrees (global 0x1187740) and
reference phase in radians (0x118745c). The latter is converted using
`phase/pi*180`. For each pair, **only when high-low > 270 degrees**, the high
sample is reduced by 360 degrees, once. A downward wrap is not corrected;
a 270-degree difference is not corrected; a 720-degree jump is corrected only
once. This asymmetric native rule is retained rather than replaced by a
generic phase unwrap.

The first delay is `-(high-low)/((s*.2)/10)*1000/360` milliseconds. The second
uses the fixed divisor `.2` even when s differs from 10. The two global phase
streams have caller-specific processing; this function does not pretend that
arbitrary complex transfer-function phases necessarily have those conventions.

Native operation 68 runs the full differencing routine with its two system
solver calls redirected to a fixture supplying the chosen phase samples.
Chart impedance-array storage is bypassed by its normal mode>=9 branch.
All differencing, conversion, comparison and output arithmetic remains original.
`native-oracle/group-delay-calls.json` records both five-byte call substitutions.
The 66 comparisons cover default/nondefault scales, both wrap directions,
the exact 270-degree boundary and adjacent floats, 720-degree jumps and zero
differences. They check the two requested frequencies and final native frequency
as well as both delays. Instructions: `initial/evidence/group-delay.asm`.

## Calculator continuation: TH, vented rear output and normal filling

The TH/TH1 integration passes distributed front volume/area, optional front
duct area/length and distributed rear volume/depth into `tapped_horn_load`.
Its summed coupled face impedance enters the main driver once; the independent
rear-load argument stays zero. The native front path is chamber then duct,
bypassed entirely if either chamber dimension is zero. Rear cylinder area is
`1000*volume_litres/depth_cm`; zero volume or depth bypasses it. Original
`0x10e4180..0x10e8f76` comparisons and detailed equations are under
`recovery/topologies/`; calculator tests compose the captured loads with
the original main-driver numeric boundary.

Normal vented output uses the same rear load, leakage and effective port length
as input loading. `vented_rear_output` follows original `0x10b6367..0x10b8914`
and returns outward SI RMS flow/pressure. Mouth power is `Re(P*conj(Q))`, with
no half factor. Main rear power subtracts leakage dissipation; the combined
reference-pressure block applies the opposite-face phase convention once.
Original operations580/131 qualify port continuation/combined output.

Finite normal Con/Exp filling uses the actual integer Tal entry and preparation
chain, reverse `0x1165810` paired with forward `0x11667f0`. Positive entered Tal
fills from the mouth, negative from the throat, zero is empty and either signed
100 is full. Material law units and source details are in
`recovery/profiles/README.md`. `HornFilling` selects each analytic segment's
matrix for both backward loading and forward propagation. No unsupported
profile/topology is silently substituted.

Main `0x10d8070` writes reference front power at saved source lines4909–4916
(global0x11877a4) from real front load times squared driver flow, before the
`0x10b3460` forward call at5004. Later SPL branches retain that value. With
filling this input power includes absorption; the calculator retains this
source convention and separately returns mouth P/Q for transmitted power.
Acoustic caller-to-driver injection is qualified, not an uninterrupted filled
application path. The three retained Par discrepancies are resolved at unchanged tolerances; see the later continuation evidence below.

At the historical checkpoint, actual thermal resistance rounding was unsupported.
The subsequently supplied KB924053 package resolved the absent OLEAUT32 dependency;
see the current supplied-runtime continuation below.
`recovery/drivers_chambers/thermal-rounding-runtime-boundary.json` records exact
byte bindings and hashes. Only the pre-round thermal product is native tested.


## Historical partial-recovery checkpoint: 188 tests / 19824 native calls

The completed combined gate is preserved as
`native-oracle/validation-checkpoint-1ede86bdf9aa.json`;87 recorded hashes
matched immediately after completion. The earlier147-test/3-failure checkpoint
is separately preserved. No numeric tolerance was widened or case removed.

Par precision required original spill/order semantics in the material-law nested
root, explicit complex quotients, asymptotic Bessel trigonometry and final Par/Y0
operation ordering. The native singular behavior remains. This is a bounded
acoustic qualification, not a general x87 transcendental emulator. See
`recovery/profiles/evidence/loss-arithmetic-resolution.md`.

Calculator source binding now includes counts, forced/maximum drive and both
passive filter networks, TH rear ducts, SH necks, CH chamber/neck branch factors,
normal distributed/lined chambers, PR face output and radiation resistance
fraction, finite normal Par filling and native phase/grid/cleanup/fixed360
sweeps. Detailed domains and native boundary equations are in
`recovery/calculator.md`, `recovery/chamber-binding/HANDOFF.md`,
`recovery/topologies/options-source-boundary.md` and
`recovery/phase_directivity/HANDOFF.md`.

`recovery/profiles/DRIVER-CONVERSION.md` qualifies the existing E-M/T-S numeric
methods with prepared forward Cms and pre-round inverse Q values. Full formatter
and rounding behavior remains separately tracked. The previously absent OLEAUT32
candidate dependency has now been supplied in KB924053; runtime qualification
is active and must not be conflated with the188-test checkpoint above.


## Supplied-runtime and remaining partials completed

Six KB924053 OLEAUT32 variants are now executed through direct VarR8Round,
VarRound(VT_R8), and the actual supplied Msvbvm60 rtcRound wrapper. The original
53-bit precision initialization was also executed and source-bound through DLL
process attachment. The portable helper retains scaled-binary64 operations,
signedzero, exactscaled even ties and the native magnitude bypass. The runtime
functions inherit rounding control; qualification specifies nearest53. Saved
53/64 tie-neighbor cases agree; that is not a universal equivalence proof.
`recovery/runtime-rounding/` records the boundary and all six versions.

Actual positive scientific Cms formatting and literal0 temperature formatting
execute through supplied VB→OLEAUT2.40.4531.0 VarFormat/tokenizer/formatting→VB
numeric coercion. The narrow environment prepares enUS/deDE locale data,
heap/BSTR/TLS services and ASCII classifications; formatting arithmetic remains
original. Original R8→BCD uses80-bit scaling,18-digit packedBCD,15-significant-
digit HALF_UP canonicalization, then the requested format. This explains retained
cases where Pythonformat differs. `recovery/runtime-formatting/` binds evidence.

Full E-M/T-S numeric output arrays are qualified after original formatting and
rounds. Qts uses already-rounded Qes/Qms. Inverse final Mms overwrites the earlier
rounded display value using rounded Fs and original Cms, leaving the final array
Mms unrounded. The new convenience APIs preserve that ordering; old prepared
APIs remain available. `recovery/profiles/DRIVER-CONVERSION.md` records captures.

Original10fa3b0 extrapolation/excess-phase now runs with actual VB/OLEAUT rounding.
Both flags, SPL-band selection, strict boundaries, time-offset0/100ms clamps and
both sums are qualified; degenerate windows requiring native out-of-array state
are explicitly rejected. `calculate_sweep` exposes this through optional
phase_processing. `recovery/runtime-phase/` documents indexing and evidence.

General and specialized phase references are bound to source branches, including
passive filters and maximum-output parallel current. The main response exposes
actual drive_reference and loaded filter_response. OD3's early mouth states and
later driver outputs remain distinct; its corrected combined calculation uses
signed mouth flows, not pressures. Native final selections qualify that binding.
See `recovery/main-phase/` and `recovery/topologies/specialized-source-options.md`.

TH1187cda is a front expansion, not a rear volume shape: positive setupfields and
Ap1/nonLrc captions select chamber*duct*shape and disable the rear path. Exact
original setup and coupling plus original forward propagation qualify the public
front_expansion option. Native Par determinant1.0000000014933277 is preserved;
no normalization or tolerance widening is applied.


## Final partial-recovery integration gate — 2026-11-01

The final combined gate passed 221 tests and 20,749 original-x86 calls, with
zero failures/errors/skips in 220.012 seconds. All 45 calculator tests passed;
all 136 recorded source/artifact hashes match. Preserved receipt:
`native-oracle/validation-checkpoint-c36e14186872.json`; report:
`native-oracle/test-report-checkpoint-c80f95c95e39.txt`. The earlier 188-test
checkpoint predates the OD3 flow correction and completed runtime integration.
No remaining implementation or wiring task is open in this agreed batch.
Windows/UI parity and the excluded broader subsystems remain unqualified.
