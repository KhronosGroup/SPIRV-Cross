#version 450
#extension GL_NV_mesh_shader : require

layout(location = 0) in vec4 color;
layout(location = 3) perprimitiveNV flat in uint prim;
layout(location = 0) out vec4 FragColor;

void main()
{
	FragColor = color + float(prim);
}
