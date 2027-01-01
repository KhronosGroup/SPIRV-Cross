#version 450
layout(points) in;
layout(max_vertices = 3, triangle_strip) out;

layout(location = 0) in vec4 vPos[1];

void emit_one(vec4 p)
{
    gl_Position = p;
    EmitVertex();
}

void main()
{
    emit_one(vPos[0] + vec4(-0.1, -0.1, 0.0, 0.0));
    gl_Position = vPos[0] + vec4(0.1, -0.1, 0.0, 0.0);
    EmitVertex();
    gl_Position = vPos[0] + vec4(0.0, 0.1, 0.0, 0.0);
    EmitVertex();
    EndPrimitive();
}
