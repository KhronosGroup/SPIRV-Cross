#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, uint Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

template<typename Tex, typename... Tp>
using spvGatherReturn = decltype(declval<Tex>().gather(declval<sampler>(), declval<Tp>()...));

// Wrapper function that processes a device texture gather with a constant offset array.
template<typename Tex, typename... Tp>
static inline __attribute__((always_inline))
spvGatherReturn<Tex, Tp...> spvGatherConstOffsets(const device Tex& t, sampler s, int2 o0, int2 o1, int2 o2, int2 o3, component c, Tp... params) METAL_CONST_ARG(c)
{
    switch (c)
    {
        case component::x:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::x).w, t.gather(s, params..., o1, component::x).w, t.gather(s, params..., o2, component::x).w, t.gather(s, params..., o3, component::x).w);
        case component::y:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::y).w, t.gather(s, params..., o1, component::y).w, t.gather(s, params..., o2, component::y).w, t.gather(s, params..., o3, component::y).w);
        case component::z:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::z).w, t.gather(s, params..., o1, component::z).w, t.gather(s, params..., o2, component::z).w, t.gather(s, params..., o3, component::z).w);
        case component::w:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::w).w, t.gather(s, params..., o1, component::w).w, t.gather(s, params..., o2, component::w).w, t.gather(s, params..., o3, component::w).w);
    }
}

// Wrapper function that processes a constant texture gather with a constant offset array.
template<typename Tex, typename... Tp>
static inline __attribute__((always_inline))
spvGatherReturn<Tex, Tp...> spvGatherConstOffsets(const constant Tex& t, sampler s, int2 o0, int2 o1, int2 o2, int2 o3, component c, Tp... params) METAL_CONST_ARG(c)
{
    switch (c)
    {
        case component::x:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::x).w, t.gather(s, params..., o1, component::x).w, t.gather(s, params..., o2, component::x).w, t.gather(s, params..., o3, component::x).w);
        case component::y:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::y).w, t.gather(s, params..., o1, component::y).w, t.gather(s, params..., o2, component::y).w, t.gather(s, params..., o3, component::y).w);
        case component::z:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::z).w, t.gather(s, params..., o1, component::z).w, t.gather(s, params..., o2, component::z).w, t.gather(s, params..., o3, component::z).w);
        case component::w:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::w).w, t.gather(s, params..., o1, component::w).w, t.gather(s, params..., o2, component::w).w, t.gather(s, params..., o3, component::w).w);
    }
}

// Wrapper function that processes a thread texture gather with a constant offset array.
template<typename Tex, typename... Tp>
static inline __attribute__((always_inline))
spvGatherReturn<Tex, Tp...> spvGatherConstOffsets(const thread Tex& t, sampler s, int2 o0, int2 o1, int2 o2, int2 o3, component c, Tp... params) METAL_CONST_ARG(c)
{
    switch (c)
    {
        case component::x:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::x).w, t.gather(s, params..., o1, component::x).w, t.gather(s, params..., o2, component::x).w, t.gather(s, params..., o3, component::x).w);
        case component::y:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::y).w, t.gather(s, params..., o1, component::y).w, t.gather(s, params..., o2, component::y).w, t.gather(s, params..., o3, component::y).w);
        case component::z:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::z).w, t.gather(s, params..., o1, component::z).w, t.gather(s, params..., o2, component::z).w, t.gather(s, params..., o3, component::z).w);
        case component::w:
            return spvGatherReturn<Tex, Tp...>(t.gather(s, params..., o0, component::w).w, t.gather(s, params..., o1, component::w).w, t.gather(s, params..., o2, component::w).w, t.gather(s, params..., o3, component::w).w);
    }
}

constant spvUnsafeArray<int2, 4> _30 = spvUnsafeArray<int2, 4>({ int2(-8), int2(-8, 7), int2(7, -8), int2(7) });

struct main0_out
{
    float4 FragColor [[color(0)]];
};

struct main0_in
{
    float3 coord [[user(locn0)]];
};

fragment main0_out main0(main0_in in [[stage_in]], texture2d_array<float> tex [[texture(0)]], sampler texSmplr [[sampler(0)]])
{
    main0_out out = {};
    out.FragColor = spvGatherConstOffsets(tex, texSmplr, int2(-8), int2(-8, 7), int2(7, -8), int2(7), component::y, in.coord.xy, uint(rint(in.coord.z)));
    return out;
}

