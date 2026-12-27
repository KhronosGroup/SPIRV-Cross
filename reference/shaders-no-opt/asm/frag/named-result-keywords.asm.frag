#version 450

layout(location = 0) flat in uint sourceValue;
layout(location = 0) out uvec4 result;

void main()
{
    uint _input = sourceValue;
    uint _input_1 = _input;
    _input = 1u;
    uint linear = _input_1 * _input_1;
    uint _half = linear + linear;
    uint threadgroup = _half * _half;
    uint _RESERVED_IDENTIFIER_FIXUP_gl_total = threadgroup + threadgroup;
    result = uvec4(linear, _half, _RESERVED_IDENTIFIER_FIXUP_gl_total, _RESERVED_IDENTIFIER_FIXUP_gl_total);
}

