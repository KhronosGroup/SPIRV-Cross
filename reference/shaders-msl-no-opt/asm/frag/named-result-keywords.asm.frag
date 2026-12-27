#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct main0_out
{
    uint4 result [[color(0)]];
};

struct main0_in
{
    uint sourceValue [[user(locn0)]];
};

fragment main0_out main0(main0_in in [[stage_in]])
{
    main0_out out = {};
    uint _input = in.sourceValue;
    uint _input_1 = _input;
    _input = 1u;
    uint linear = _input_1 * _input_1;
    uint _half = linear + linear;
    uint threadgroup0 = _half * _half;
    uint _RESERVED_IDENTIFIER_FIXUP_gl_total = threadgroup0 + threadgroup0;
    out.result = uint4(linear, _half, _RESERVED_IDENTIFIER_FIXUP_gl_total, _RESERVED_IDENTIFIER_FIXUP_gl_total);
    return out;
}

