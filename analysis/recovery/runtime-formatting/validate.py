"""Bounded original tokenizer/formatter/coercion proof, positive numeric Cms."""
from decimal import Decimal, localcontext, ROUND_HALF_EVEN, ROUND_HALF_UP
import hashlib
import json
from math import floor, frexp, inf, log10, nextafter
from pathlib import Path
import struct
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT))
from hornresp_math import _extended
from hornresp_driver_conversion import _scientific_compliance
from hornresp_rounding import prepare_temperature_c


def candidate(value):
    """Original oa2k packed-BCD scale,15-digit conversion,3-digit formatting."""
    with localcontext() as context:
        context.prec=100
        exponent=((frexp(value)[1]-1-57)*0x4d10+0xffff)>>16
        scale=-exponent
        power=1
        packed=Decimal(value)
        while scale:
            digit=abs(scale)&15
            if digit:
                coefficient=_extended(Decimal(10)**(digit*power*(1 if scale>0 else -1)))
                packed=_extended(packed*coefficient)
            scale=(1 if scale>0 else -1)*(abs(scale)>>4)
            power*=16
        packed=packed.to_integral_value(rounding=ROUND_HALF_EVEN)*Decimal(10)**exponent
        canonical=packed.quantize(Decimal(1).scaleb(packed.adjusted()-14),rounding=ROUND_HALF_UP)
        rounded=canonical.quantize(Decimal(1).scaleb(canonical.adjusted()-2),rounding=ROUND_HALF_UP)
        mantissa,power=format(rounded,'.2E').split('E')
        return f'{mantissa}E{int(power):+03d}',float(rounded)


calls=[]


def original(value,locale,operation=0):
    packet=struct.pack('<I12d',operation,value,0x27f,locale,*([0]*9))
    native=HERE/'native'
    result=subprocess.run([str(native/name) for name in ('oracle','vb-image.bin','oa2k.image.bin','helpers.bin','horn-image.bin')],
                          input=packet,capture_output=True,timeout=5)
    assert result.returncode==0,(value,locale,operation,result.stderr)
    head=struct.unpack('<4d',result.stdout[:32])
    text=result.stdout[32:32+2*int(head[2])].decode('utf-16le')
    calls.append({'operation':operation,'value':value,'locale':locale,'text':text,'parsed':head[3],
        'input_hex':packet.hex(),'output_hex':result.stdout.hex(),
        'input_sha256':hashlib.sha256(packet).hexdigest(),
        'output_sha256':hashlib.sha256(result.stdout).hexdigest()})
    return text,head[3]


paths=[HERE/name for name in ('build.py','native_oracle.c','native_host.c','validate.py',
    'native/manifest.json','native/imports.inc','native/profile_support.inc','native/fixture.inc',
    'native/oracle','native/helpers.bin','native/vb-image.bin','native/oa2k.image.bin','native/horn-image.bin')]
paths += [ROOT/name for name in ('hornresp_math.py','analysis/initial/extracted/Msvbvm60.dll',
    'hornresp_driver_conversion.py','hornresp_rounding.py',
    'analysis/runtime/kb924053/members/oa2k.dll','analysis/recovery/runtime-rounding/build.py',
    'analysis/recovery/profiles/native_oracle.c','analysis/recovery/profiles/fixture.inc',
    'analysis/recovery/profiles/native/image.bin','analysis/recovery/profiles/native/seh-patches.json',
    'analysis/initial/extracted/Hornresp.exe')]
hashes={str(path.relative_to(ROOT)):hashlib.sha256(path.read_bytes()).hexdigest() for path in paths}

# Prove every scale coefficient used by the original three nibble groups.
image=(HERE/'native/oa2k.image.bin').read_bytes()
assert struct.unpack_from('<H',image,0x779db2a2-0x779b0000)[0]==0x137f
with localcontext() as context:
    context.prec=100
    for sign,table in ((1,0x779db584),(-1,0x779db6ba)):
        for group in range(3):
            for digit in range(1,16 if group<2 else 2):
                exponent=sign*digit*(16**group)
                bits,power=struct.unpack_from('<QH',image,table-0x779b0000+150*group+10*(digit-1))
                exact=Decimal(bits)*Decimal(2)**((power&0x7fff)-16383-63)
                assert exact==_extended(Decimal(10)**exponent),exponent

values=[.0002805149806220252,.0005610299612440504,.0002103862354665189,
        1e-99,1e99,1e-6,1.,1e6]
for tie in (.0001005,.0002805,.0002815,.0009985,.0009995):
    step=10**(floor(log10(tie))-14)
    for center in (tie-step/2,tie,tie+step/2):
        values.extend((nextafter(center,0),center,nextafter(center,inf)))
for value in dict.fromkeys(values):
    expected,parsed=candidate(value)
    assert _scientific_compliance(value)==(expected,parsed)
    for locale in (0x409,0x407):
        text,actual=original(value,locale)
        assert text==(expected if locale==0x409 else expected.replace('.',',')),(value,text,expected)
        assert actual==parsed,(value,locale,actual,parsed)
assert original(.0002804999999999995,0x409,1)==('0.0002805',.0002805)
assert candidate(.0002804999999999995)==('2.81E-04',.000281)
assert format(.0002804999999999995,'.2E')=='2.80E-04'
temperatures=[-.5,-.4,-0.,0.,.4,.5]
for tie in (-20.5,-19.5,19.5,20.5):
    temperatures.extend((nextafter(tie,-inf),tie,nextafter(tie,inf)))
for value in temperatures:
    expected=prepare_temperature_c(value)
    for locale in (0x409,0x407):
        text,parsed=original(value,locale,2)
        assert text==str(int(expected))
        assert struct.pack('<d',parsed)==struct.pack('<d',expected)
unchanged=all(hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==digest for name,digest in hashes.items())
assert unchanged
receipt={'scope':'Actual suppliedVB rtcVarFromFormatVar -> oa2k VarFormat/tokenizer/formatter '
    '-> suppliedVB R8 coercion, positive numeric Cms/literal0.00E+00 and finite temperature/literal0, prepared enUS/deDE numeric '
    'locale/ASCII services, single-thread TLS/IMalloc environment. No original instruction patches.',
    'success':True,'native_calls':len(calls),'power_table_assertions':62,
    'source_and_binary_hashes_match_after_test':unchanged,
    'locales':{'1033':'prepared enUS numeric data','1031':'prepared deDE numeric data'},
    'sha256':hashes,'calls':calls}
(HERE/'validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(f'PASS: {len(calls)} original formatting/coercion calls,62 exact power-table assertions')
