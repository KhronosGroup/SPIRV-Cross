#pragma clang diagnostic ignored "-Wmissing-prototypes"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

inline uint spvSubgroupInvocationID()
{
    uint2 ballot = as_type<uint2>((simd_vote::vote_t)simd_ballot(true));
    uint rank = simd_prefix_exclusive_sum(1u);
    uint lane = 0u;
    uint bits = ballot.x;
    uint count = popcount(bits);
    if (rank >= count)
    {
        rank -= count;
        lane = 32u;
        bits = ballot.y;
    }
    for (uint shift = 16u; shift > 0u; shift >>= 1u)
    {
        count = popcount(bits & ((1u << shift) - 1u));
        if (rank >= count)
        {
            rank -= count;
            lane += shift;
            bits >>= shift;
        }
    }
    return lane;
}

struct main0_out
{
    uint vLane [[user(locn0)]];
    float4 gl_Position [[position]];
};

[[ patch(triangle, 0) ]] vertex main0_out main0(float3 gl_TessCoord [[position_in_patch]])
{
    main0_out out = {};
    uint gl_SubgroupInvocationID = spvSubgroupInvocationID();
    out.gl_Position = float4(gl_TessCoord, 1.0);
    out.vLane = gl_SubgroupInvocationID;
    return out;
}

