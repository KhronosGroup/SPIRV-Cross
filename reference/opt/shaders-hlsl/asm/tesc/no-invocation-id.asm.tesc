static float4 gl_PositionIn[4];
static float gl_TessLevelOuter[4];
static float gl_TessLevelInner[2];
static int gl_PatchVerticesIn;
static float4 pBounds;

struct SPIRV_Cross_Input
{
    float4 gl_PositionIn : SV_Position;
};

struct SPIRV_Cross_PatchConstant
{
    float gl_TessLevelOuter[4] : SV_TessFactor;
    float gl_TessLevelInner[2] : SV_InsideTessFactor;
    float4 pBounds : PATCH0;
};

struct SPIRV_Cross_Output
{
};

void tesc_main()
{
    float4 _80;
    _80 = 0.0f.xxxx;
    for (int _79 = 0; _79 < gl_PatchVerticesIn; )
    {
        _80 += gl_PositionIn[_79];
        _79++;
        continue;
    }
    float _52 = clamp(length(_80.xyz), 1.0f, 64.0f);
    pBounds = _80;
    gl_TessLevelOuter[0] = _52;
    gl_TessLevelOuter[1] = _52;
    gl_TessLevelOuter[2] = _52;
    gl_TessLevelOuter[3] = _52;
    gl_TessLevelInner[0] = _52;
    gl_TessLevelInner[1] = _52;
}

SPIRV_Cross_PatchConstant tesc_patch_constants(InputPatch<SPIRV_Cross_Input, 4> stage_input)
{
    gl_PatchVerticesIn = 4;
    for (int i = 0; i < 4; i++)
    {
        gl_PositionIn[i] = stage_input[i].gl_PositionIn;
    }
    tesc_main();
    SPIRV_Cross_PatchConstant patch_output;
    patch_output.gl_TessLevelOuter[0] = gl_TessLevelOuter[0];
    patch_output.gl_TessLevelOuter[1] = gl_TessLevelOuter[1];
    patch_output.gl_TessLevelOuter[2] = gl_TessLevelOuter[2];
    patch_output.gl_TessLevelOuter[3] = gl_TessLevelOuter[3];
    patch_output.gl_TessLevelInner[0] = gl_TessLevelInner[0];
    patch_output.gl_TessLevelInner[1] = gl_TessLevelInner[1];
    patch_output.pBounds = pBounds;
    return patch_output;
}

[domain("quad")]
[partitioning("integer")]
[outputtopology("triangle_ccw")]
[outputcontrolpoints(4)]
[patchconstantfunc("tesc_patch_constants")]
void main(InputPatch<SPIRV_Cross_Input, 4> stage_input, uint gl_InvocationIDIn : SV_OutputControlPointID)
{
    gl_PatchVerticesIn = 4;
    for (int i = 0; i < 4; i++)
    {
        gl_PositionIn[i] = stage_input[i].gl_PositionIn;
    }
    tesc_main();
}
