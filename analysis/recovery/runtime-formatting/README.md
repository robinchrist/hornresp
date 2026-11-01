# Original scientific and integer numeric formatting

This isolated fixture runs the supplied Msvbvm60 and the preserved
KB924053 `oa2k.dll` OLEAUT32 candidate, version2.40.4531.0. Original DLL
instruction bytes are unchanged. It qualifies two fixed numeric patterns:
positive Cms with `0.00E+00`, and finite temperature values with `0`.
The fixture also composes original frmCalcDriver arithmetic with these actual
runtime formatting/coercion calls and original decimal rounding.

This is **one OLEAUT formatter candidate** with explicitly prepared enUS/deDE
numeric locale data. The supplied package has five other OS-specific OLEAUT
builds; their formatter paths and the OS version actually used by Hornresp
have not been established here. The separate rounding fixture qualifies its
six numeric rounding paths. No full Windows startup, user locale overrides,
general text/date/currency formatting or UI behavior is claimed.

## Exact runtime chain

Hornresp's IAT401090 calls supplied VB `rtcVarFromFormatVar`7351753B, which
calls `rtcBstrFromFormatVar`73517458. At73517505 the latter calls pointer
7352FDF8. The original initializer resolves the literal `VarFormat` at73439F80
and stores the address at7342FAF0. This fixture installs the original oa2k
`VarFormat`779F1D60 in that exact slot. The native function calls original
`VarTokenizeFormatString`779F1B10 and `VarFormatFromTokens`779EF760.

The actual output is VT_BSTR. Supplied VB `__vbaR8Var`7350879B then runs its
original string-to-number path via OLE `VariantChangeTypeEx`779DBE30. Thus the
prepared number is also an original runtime result, not Python parsing
substituted for native coercion. `source-boundaries.asm` retains exact original
instruction spans and hashes for these boundaries and their arithmetic.

## Prepared environment

Unlike VarRound, VarFormat requires locale, allocation and thread state. The
fixture provides a single prepared thread and a bounded zero-initialized heap,
with IMalloc allocate/reallocate/free and TLS storage. Critical sections are
single-thread no-ops; interlocked counters advance normally. It selects the
original DLL startup's own fallback NLS cache-counter function779C2690 in its
resolved pointer77A3BBBC, with counter0. DLL startup itself is not run.

`GetUserDefaultLCID`/`GetSystemDefaultLCID` return the packet's409 or407.
`GetLocaleInfoA/W` returns only the explicit numeric field set in
`native_oracle.c`: decimal/thousands separators, grouping, signs, leading-zero
and currency-layout metadata. Decimal/thousands are `.`/`,` for prepared
enUS and `,`/`.` for prepared deDE. Ancillary currency strings are ASCII
`$`/`USD` or `EUR`; these fixed patterns do not emit currency. This is a
prepared numeric configuration, not a complete Windows locale catalog.

The remaining supported services are bounded ASCII case comparison/mapping,
classification, and byte/wide encoding. They reject characters, flags, sizes
or locale IDs outside their traced scope. Unhandled imports fail explicitly.
No adapter implements number-to-digits, scientific rounding or decimal
rounding; those operations remain original DLL instructions. The VB language
mode global retains its mapped zero state (formatter flags0).

The fixture selects x87 control word027F, matching the supplied VB PC53 reset
initializer qualified separately. Original packed-BCD conversion temporarily
loads its own0137F word (64 significant binary bits) and restores the caller's
word. The portable implementation preserves that distinction.

## Portable arithmetic and retained boundary

Original VarBstrFromR8 first estimates a decimal scale from the binary exponent,
multiplies by original80-bit power-table entries, and uses FBSTP to round to an
18-digit packed BCD integer. It then rounds to15 significant decimal digits,
half upward. The fixed scientific pattern performs another half-up round to
three significant digits. The portable `_canonical_decimal` and
`_scientific_compliance` retain these stages using standard-library Decimal
and explicit64-bit binary rounding. All62 original positive/reciprocal power
coefficients used by the three nibble groups match the generated coefficients
exactly; none are hardcoded result packets.

This intermediate conversion materially affects results:

```
input R8                         0.0002804999999999995
original canonical string        0.0002805
original scientific enUS         2.81E-04
original scientific deDE         2,81E-04
original parsed number           0.000281
direct Python .2E                2.80E-04
```

Temperature `0` formatting uses the same15-digit canonicalization, then rounds
halfway magnitudes upward. Consequently20.5 becomes21, -20.5 becomes-21, and
the R8 immediately below20.5 also becomes21 after canonicalization. This is
different from rtcRound's scaled ties-to-even operation. Formatted zero loses
its negative sign. `hornresp_rounding.prepare_temperature_c` restores this
preparation before the existing thermal arithmetic; `round_r8` is unchanged.

## Original conversion composition

Operations10/11 run original5CFDA0/5D1130 from an independently copied profile
image. That image retains its238 scoped SEH replacements and pre-existing
prefix stops; no original conversion arithmetic instructions were patched.
The support code is copied from the existing profile fixture into this
namespace, leaving all shared/profile artifacts unchanged.

Numeric Variant adapters preserve BSTR values and use actual supplied VB R8
coercion for arithmetic. All scientific and decimal-round calls use actual
VB/OLE functions. The forward path captures the six rounded E-M output array
fields before its first UI call. The inverse path allows only the fixed Qts
text write through inert control adapters, then captures the final eight
numeric array fields before auxiliary display. Qes and Qms are rounded before
Qts. The last auxiliary Mms field is recomputed from already-rounded Fs and
input Cms; that final array field is unrounded. A retained500.005cm² inverse
case also proves the original cm²→m²→cm² round trip before display rounding.

`profiles/driver-conversion-validation.json` records five passing tests and48
original calls:12 prepared-boundary calls,26 full method/runtime compositions
across both prepared locales, and10 scientific boundary checks. All seven
primary inverse fields and all six forward fields match exactly; the final
unrounded inverse Mms retains2e-12relative/2e-14absolute bounds.

`validation.json` independently retains135 original formatter/coercion calls
(99 scientific/canonical and36 integer-temperature),62 exact coefficient
checks, raw input/output packets and hashes, and an end-of-test hash check.

Reproduce:

```
python analysis/recovery/runtime-formatting/build.py
python analysis/recovery/runtime-formatting/validate.py
python analysis/recovery/profiles/validate_driver_conversion.py
```

The host links at7B000000 to keep its randomized heap above all preferred DLL
mappings. Inputs and all original package/executable/database artifacts remain
read only. The fixture does not install, launch or register any Windows DLL.
