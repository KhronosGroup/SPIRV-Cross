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
    float4 vIn [[user(locn0)]];
};

static inline __attribute__((always_inline))
float small_func(thread const float& x)
{
    return x * 2.0;
}

static __attribute__((noinline))
float4 large_func(thread const float4& v)
{
    float4 acc = float4(0.0);
    for (int i = 0; i < 4; i++)
    {
        acc += (sin(v * float(i)) * cos(v + float4(float(i))));
        acc = (acc * 0.5) + fract((v * 3.0) + acc);
        float param = acc.x;
        float param_1 = acc.y;
        float param_2 = acc.z;
        float param_3 = acc.w;
        acc += float4(small_func(param), small_func(param_1), small_func(param_2), small_func(param_3));
    }
    return acc;
}

static inline __attribute__((always_inline))
float4 called_once(thread const float4& v)
{
    float4 param = v;
    float4 param_1 = v.yzwx;
    float4 param_2 = v.zwxy;
    return (large_func(param) + large_func(param_1)) + large_func(param_2);
}

fragment main0_out main0(main0_in in [[stage_in]])
{
    main0_out out = {};
    float4 param = in.vIn;
    float param_1 = in.vIn.x;
    out.FragColor = called_once(param) + float4(small_func(param_1));
    return out;
}

