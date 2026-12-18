#version 450

layout(binding = 0) uniform sampler2D uTex;
layout(location = 0) in vec2 vUV;
layout(location = 0) out vec4 FragColor;

float bias(float x) { return x + 1.0; }
float level(float x) { return x * 2.0; }
vec2 gradient2d(vec2 x) { return x * 0.5; }
vec3 gradient3d(vec3 x) { return x * 0.5; }
vec3 gradientcube(vec3 x) { return x * 0.25; }
float min_lod_clamp(float x) { return x - 1.0; }

void main()
{
	vec2 g = gradient2d(vUV);
	FragColor = textureLod(uTex, vUV, level(1.0));
	FragColor += texture(uTex, vUV, bias(0.5));
	FragColor += textureGrad(uTex, vUV, g, g);
	FragColor += vec4(gradient3d(vec3(vUV, 1.0)) + gradientcube(vec3(vUV, 2.0)), min_lod_clamp(3.0));
}
