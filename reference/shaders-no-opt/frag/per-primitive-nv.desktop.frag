#version 450
#extension GL_NV_mesh_shader : require

layout(location = 0) out vec4 FragColor;
layout(location = 0) in vec4 color;
layout(location = 3) flat perprimitiveNV in uint prim;

void main()
{
    FragColor = color + vec4(float(prim));
}

