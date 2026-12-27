static uint sourceValue;
static uint4 result;

struct SPIRV_Cross_Input
{
    nointerpolation uint sourceValue : TEXCOORD0;
};

struct SPIRV_Cross_Output
{
    uint4 result : SV_Target0;
};

void frag_main()
{
    uint _input = sourceValue;
    uint _input_1 = _input;
    _input = 1u;
    uint _linear = _input_1 * _input_1;
    uint _half = _linear + _linear;
    uint threadgroup = _half * _half;
    uint _RESERVED_IDENTIFIER_FIXUP_gl_total = threadgroup + threadgroup;
    result = uint4(_linear, _half, _RESERVED_IDENTIFIER_FIXUP_gl_total, _RESERVED_IDENTIFIER_FIXUP_gl_total);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    sourceValue = stage_input.sourceValue;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.result = result;
    return stage_output;
}
