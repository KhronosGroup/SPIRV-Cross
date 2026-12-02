Texture2D<float4> uTextures[8] : register(t0, space0);
SamplerComparisonState uSampler : register(s8, space0);

static float FragColor;
static int vIndex;
static float3 vUV;

struct SPIRV_Cross_Input
{
    nointerpolation int vIndex : TEXCOORD0;
    float3 vUV : TEXCOORD1;
};

struct SPIRV_Cross_Output
{
    float FragColor : SV_Target0;
};

void frag_main()
{
    int _19 = vIndex;
    FragColor = uTextures[NonUniformResourceIndex(_19)].SampleCmp(uSampler, vUV.xy, vUV.z);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    vIndex = stage_input.vIndex;
    vUV = stage_input.vUV;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.FragColor = FragColor;
    return stage_output;
}
