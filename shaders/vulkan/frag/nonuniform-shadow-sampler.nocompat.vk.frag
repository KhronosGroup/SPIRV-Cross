#version 450
#extension GL_EXT_nonuniform_qualifier : require

layout(set = 0, binding = 0) uniform texture2D uTextures[8];
layout(set = 0, binding = 8) uniform samplerShadow uSampler;

layout(location = 0) flat in int vIndex;
layout(location = 1) in vec3 vUV;
layout(location = 0) out float FragColor;

void main()
{
	FragColor = texture(nonuniformEXT(sampler2DShadow(uTextures[nonuniformEXT(vIndex)], uSampler)), vUV);
}
