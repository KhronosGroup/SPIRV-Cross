#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct main0_out
{
    float4 FragColor [[color(0)]];
};

struct main0_in
{
    float2 vUV [[user(locn0)]];
};

fragment main0_out main0(main0_in in [[stage_in]], texture2d<float> uTex [[texture(0)]], sampler uTexSmplr [[sampler(0)]])
{
    main0_out out = {};
    float2 _117 = in.vUV * 0.5;
    out.FragColor = uTex.sample(uTexSmplr, in.vUV, level(2.0));
    out.FragColor += uTex.sample(uTexSmplr, in.vUV, bias(1.5));
    out.FragColor += uTex.sample(uTexSmplr, in.vUV, gradient2d(_117, _117));
    out.FragColor += float4((float3(in.vUV, 1.0) * 0.5) + (float3(in.vUV, 2.0) * 0.25), 2.0);
    return out;
}

