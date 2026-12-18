#pragma clang diagnostic ignored "-Wmissing-prototypes"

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

static inline __attribute__((always_inline))
float2 gradient2d0(thread const float2& x)
{
    return x * 0.5;
}

static inline __attribute__((always_inline))
float level0(thread const float& x)
{
    return x * 2.0;
}

static inline __attribute__((always_inline))
float bias0(thread const float& x)
{
    return x + 1.0;
}

static inline __attribute__((always_inline))
float3 gradient3d0(thread const float3& x)
{
    return x * 0.5;
}

static inline __attribute__((always_inline))
float3 gradientcube0(thread const float3& x)
{
    return x * 0.25;
}

static inline __attribute__((always_inline))
float min_lod_clamp0(thread const float& x)
{
    return x - 1.0;
}

fragment main0_out main0(main0_in in [[stage_in]], texture2d<float> uTex [[texture(0)]], sampler uTexSmplr [[sampler(0)]])
{
    main0_out out = {};
    float2 param = in.vUV;
    float2 g = gradient2d0(param);
    float param_1 = 1.0;
    out.FragColor = uTex.sample(uTexSmplr, in.vUV, level(level0(param_1)));
    float param_2 = 0.5;
    out.FragColor += uTex.sample(uTexSmplr, in.vUV, bias(bias0(param_2)));
    out.FragColor += uTex.sample(uTexSmplr, in.vUV, gradient2d(g, g));
    float3 param_3 = float3(in.vUV, 1.0);
    float3 param_4 = float3(in.vUV, 2.0);
    float param_5 = 3.0;
    out.FragColor += float4(gradient3d0(param_3) + gradientcube0(param_4), min_lod_clamp0(param_5));
    return out;
}

