# Lossy Par arithmetic resolution — 2026-11-01

The three retained failures in `partial-filling-parabolic-failures.json` now pass
their original comparison (`2e-8` relative, `2e-10` absolute). The fourth packet
still reaches the original zero denominator and raises `ZeroDivisionError` in
Python. No cases were removed and no tolerance was increased.

The old attribution remains useful but incomplete: substituting native complex
trig makes all nine **saved** asymptotic Bessel arguments bit-identical. The
saved reduction's `wavenumber`/`impedance` fields were Python-prepared values,
not captures from the native propagation prefix. Actual operation23 captures
at200/800Hz differ by several ulps. Substituting only the improved Bessel trig
therefore does not fix the original joined packets.

The corrected implementation follows these saved original expressions:

- `analysis/vb6-current/pass-6/00aee890.c`, propagation prefix, and equivalent
  `00c05fb0.c`: the roots of `1+i*y` keep the first square root, addition or
  subtraction of1, division by2, and second square root on the x87 stack until
  the final binary64 spill. The subsequent real and imaginary quotients are
  separate scalar operations. Python's generic complex division and the
  earlier spilled nested root changed their last bits. `_sqrt_one_plus_imaginary`
  preserves the register precision and `propagation_values` preserves the
  scalar expression order. Actual operation23 values at both retained
  frequencies now match every component exactly.
- `complex-cosine-x87.txt`, native1116AF0/1117010: exponential values spill
  binary64; the trig result, exponential sum/difference, multiplication and
  division retain64 significant binary bits. `_extended_complex_trig` restores
  these intermediate roundings only in asymptotic Bessel evaluation. Ordinary
  segment trig remains unchanged. All nine saved Bessel arguments match actual
  operation15 bit-for-bit.
- `01117470.c`, Y0 series result: native scales the logarithm/J0 product and
  harmonic sum separately, then subtracts. Scaling their difference instead
  changes a last bit used by normal filled Par.
- `01112b30.c`: native multiplies each cross-product by the far argument before
  the final scale, and uses separate scalar quotient components for the flow
  coefficient. `parabolic_transfer` retains that order.

`losses-finish-validation.json` records17 passing test methods and572 original
x86 calls, with raw input/output bytes, per-packet hashes, source/harness hashes
and a successful end-of-test hash check. This includes all360 retained partial
material cases, five bypass checks, exact primitive regressions, existing
Bessel/Par/prefix branches,12 existing normal Con/Exp callers and14 new normal
Par callers, plus19 public `horn_load` caller checks including six Par cases.
Normal callers retain `3e-11` relative and `2e-13` absolute bounds.

The14 normal Par cases use the actual integer Tal key handler D7B130, preparation
E761C0, DF99B0 split, complete normal load DD2F30/1165810 and forward11667F0.
They cover both entered signs, either full sign, empty, Fr0, equal areas,
contraction, near-equal areas, both sides of the material conical fallback,
and the former cancellation geometries. The private fixture adds the existing
Par label and delegates Bessel coefficient construction to its already-used
bounded constructor. The refreshed receipt uses238 scoped SEH patches (six
additional patches cover the later numeric driver conversion methods) and the
same two prefix stops; no original arithmetic bytes were patched.

This establishes the existing finite normal Con/Exp/Par filling path. It does
not establish a general x87 transcendental emulator or the Windows/VB6 UI,
uninterrupted driver application, infinite filled horns or other topology
filling. The original approximation's cancellation and singularities are
preserved rather than stabilized or normalized.
