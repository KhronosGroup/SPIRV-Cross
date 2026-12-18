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
using spvGatherCompareReturn = decltype(declval<Tex>().gather_compare(declval<sampler>(), declval<Tp>()...));

// Wrapper function that processes a device texture gather with a constant offset array.
template<typename Tex, typename... Tp>
static inline __attribute__((always_inline))
spvGatherCompareReturn<Tex, Tp...> spvGatherCompareConstOffsets(const device Tex& t, sampler s, int2 o0, int2 o1, int2 o2, int2 o3, Tp... params)
{
    return spvGatherCompareReturn<Tex, Tp...>(t.gather_compare(s, params..., o0).w, t.gather_compare(s, params..., o1).w, t.gather_compare(s, params..., o2).w, t.gather_compare(s, params..., o3).w);
}

// Wrapper function that processes a constant texture gather with a constant offset array.
template<typename Tex, typename... Tp>
static inline __attribute__((always_inline))
spvGatherCompareReturn<Tex, Tp...> spvGatherCompareConstOffsets(const constant Tex& t, sampler s, int2 o0, int2 o1, int2 o2, int2 o3, Tp... params)
{
    return spvGatherCompareReturn<Tex, Tp...>(t.gather_compare(s, params..., o0).w, t.gather_compare(s, params..., o1).w, t.gather_compare(s, params..., o2).w, t.gather_compare(s, params..., o3).w);
}

// Wrapper function that processes a thread texture gather with a constant offset array.
template<typename Tex, typename... Tp>
static inline __attribute__((always_inline))
spvGatherCompareReturn<Tex, Tp...> spvGatherCompareConstOffsets(const thread Tex& t, sampler s, int2 o0, int2 o1, int2 o2, int2 o3, Tp... params)
{
    return spvGatherCompareReturn<Tex, Tp...>(t.gather_compare(s, params..., o0).w, t.gather_compare(s, params..., o1).w, t.gather_compare(s, params..., o2).w, t.gather_compare(s, params..., o3).w);
}

template <typename T>
static inline depth2d<T> spvDepthCast(texture2d<T> t)
{
    return reinterpret_cast<thread const depth2d<T> &>(t);
}

template <typename T>
static inline depth2d_array<T> spvDepthCast(texture2d_array<T> t)
{
    return reinterpret_cast<thread const depth2d_array<T> &>(t);
}

template <typename T>
static inline depthcube<T> spvDepthCast(texturecube<T> t)
{
    return reinterpret_cast<thread const depthcube<T> &>(t);
}

template <typename T>
static inline depthcube_array<T> spvDepthCast(texturecube_array<T> t)
{
    return reinterpret_cast<thread const depthcube_array<T> &>(t);
}

constant spvUnsafeArray<int2, 4> _38 = spvUnsafeArray<int2, 4>({ int2(-8, 3), int2(-4, 7), int2(0, 3), int2(3, 0) });

struct main0_out
{
    float4 FragColor [[color(0)]];
};

struct main0_in
{
    float2 coord [[user(locn0)]];
    float2 compare_value [[user(locn1)]];
};

fragment main0_out main0(main0_in in [[stage_in]], texture2d<float> tex [[texture(0)]], sampler texSmplr [[sampler(0)]])
{
    main0_out out = {};
    out.FragColor = spvGatherCompareConstOffsets(spvDepthCast(tex), texSmplr, int2(-8, 3), int2(-4, 7), int2(0, 3), int2(3, 0), in.coord, in.compare_value.x);
    return out;
}

