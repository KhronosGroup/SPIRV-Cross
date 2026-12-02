struct S
{
    float a;
    float2 b;
};

static const float _16[2] = { 1.0f, 2.0f };
static const S _23 = { 1.0f, float2(2.0f, 3.0f) };

static int gl_InvocationID;
static float gl_TessLevelOuter[4];
static float gl_TessLevelInner[2];
static float4 vOut[3];
static float4 vIn[3];

struct SPIRV_Cross_Input
{
    float4 vIn : TEXCOORD0;
};

struct SPIRV_Cross_PatchConstant
{
    float gl_TessLevelOuter[3] : SV_TessFactor;
    float gl_TessLevelInner : SV_InsideTessFactor;
};

struct SPIRV_Cross_Output
{
    float4 vOut : TEXCOORD0;
};

static float scalar = 0.0f;
static float arr[2] = { 0.0f, 0.0f };
static S s = { 0.0f, 0.0f.xx };

void tesc_main()
{
    int _31 = gl_InvocationID & 1;
    arr[_31] += 1.0f;
    s.a += 1.0f;
    vOut[gl_InvocationID] = vIn[gl_InvocationID] * scalar;
    if (gl_InvocationID == 2)
    {
        gl_TessLevelOuter[0] = scalar;
        gl_TessLevelOuter[1] = arr[0] + arr[1];
        gl_TessLevelOuter[2] = s.a + s.b.x;
        gl_TessLevelInner[0] = scalar;
    }
}

SPIRV_Cross_PatchConstant tesc_patch_constants(InputPatch<SPIRV_Cross_Input, 3> stage_input, const OutputPatch<SPIRV_Cross_Output, 3> stage_output)
{
    for (int i = 0; i < 3; i++)
    {
        vIn[i] = stage_input[i].vIn;
    }
    for (int j = 0; j < 3; j++)
    {
        vOut[j] = stage_output[j].vOut;
    }
    [unroll]
    for (int invocation = 0; invocation < 3; invocation++)
    {
        scalar = 0.0f;
        float _2ident[2] = { 0.0f, 0.0f };
        arr = _2ident;
        S _3ident = { 0.0f, 0.0f.xx };
        s = _3ident;
        gl_InvocationID = invocation;
        tesc_main();
    }
    SPIRV_Cross_PatchConstant patch_output;
    patch_output.gl_TessLevelOuter[0] = gl_TessLevelOuter[0];
    patch_output.gl_TessLevelOuter[1] = gl_TessLevelOuter[1];
    patch_output.gl_TessLevelOuter[2] = gl_TessLevelOuter[2];
    patch_output.gl_TessLevelInner = gl_TessLevelInner[0];
    return patch_output;
}

[domain("tri")]
[partitioning("integer")]
[outputtopology("triangle_ccw")]
[outputcontrolpoints(3)]
[patchconstantfunc("tesc_patch_constants")]
SPIRV_Cross_Output main(InputPatch<SPIRV_Cross_Input, 3> stage_input, uint gl_InvocationIDIn : SV_OutputControlPointID)
{
    for (int i = 0; i < 3; i++)
    {
        vIn[i] = stage_input[i].vIn;
    }
    SPIRV_Cross_Output stage_output;
    [forcecase]
    switch (gl_InvocationIDIn)
    {
        case 0:
        {
            gl_InvocationID = 0;
            tesc_main();
            stage_output.vOut = vOut[0];
            break;
        }
        case 1:
        {
            gl_InvocationID = 1;
            tesc_main();
            stage_output.vOut = vOut[1];
            break;
        }
        default:
        {
            gl_InvocationID = 2;
            tesc_main();
            stage_output.vOut = vOut[2];
            break;
        }
    }
    return stage_output;
}
