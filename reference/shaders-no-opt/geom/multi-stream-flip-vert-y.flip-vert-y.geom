#version 450
layout(triangles) in;
layout(max_vertices = 2, points) out;

void main()
{
    gl_Position = gl_in[0].gl_Position;
    gl_Position.y = -gl_Position.y;
    EmitStreamVertex(0);
    EndStreamPrimitive(0);
    gl_Position = gl_in[0].gl_Position + vec4(2.0);
    gl_Position.y = -gl_Position.y;
    EmitStreamVertex(1);
    EndStreamPrimitive(1);
}

