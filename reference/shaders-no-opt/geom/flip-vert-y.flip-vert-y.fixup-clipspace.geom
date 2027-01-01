#version 450
layout(points) in;
layout(max_vertices = 3, triangle_strip) out;

layout(location = 0) in vec4 vPos[1];

void emit_one(vec4 p)
{
    gl_Position = p;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
    gl_Position.y = -gl_Position.y;
    EmitVertex();
}

void main()
{
    vec4 param = vPos[0] + vec4(-0.100000001490116119384765625, -0.100000001490116119384765625, 0.0, 0.0);
    emit_one(param);
    gl_Position = vPos[0] + vec4(0.100000001490116119384765625, -0.100000001490116119384765625, 0.0, 0.0);
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
    gl_Position.y = -gl_Position.y;
    EmitVertex();
    gl_Position = vPos[0] + vec4(0.0, 0.100000001490116119384765625, 0.0, 0.0);
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
    gl_Position.y = -gl_Position.y;
    EmitVertex();
    EndPrimitive();
}

