static float4 gl_Position;
static float4 vPos[1];

struct SPIRV_Cross_Input
{
    float4 vPos : TEXCOORD0;
};

struct SPIRV_Cross_Output
{
    float4 gl_Position : SV_Position;
};

void emit_one(float4 p, inout TriangleStream<SPIRV_Cross_Output> geometry_stream)
{
    gl_Position = p;
    {
        SPIRV_Cross_Output stage_output;
        stage_output.gl_Position = gl_Position;
        stage_output.gl_Position.y = -stage_output.gl_Position.y;
        geometry_stream.Append(stage_output);
    }
}

void geom_main(point SPIRV_Cross_Input stage_input[1], inout TriangleStream<SPIRV_Cross_Output> geometry_stream)
{
    float4 param = vPos[0] + float4(-0.100000001490116119384765625f, -0.100000001490116119384765625f, 0.0f, 0.0f);
    emit_one(param, geometry_stream);
    gl_Position = vPos[0] + float4(0.100000001490116119384765625f, -0.100000001490116119384765625f, 0.0f, 0.0f);
    {
        SPIRV_Cross_Output stage_output;
        stage_output.gl_Position = gl_Position;
        stage_output.gl_Position.y = -stage_output.gl_Position.y;
        geometry_stream.Append(stage_output);
    }
    gl_Position = vPos[0] + float4(0.0f, 0.100000001490116119384765625f, 0.0f, 0.0f);
    {
        SPIRV_Cross_Output stage_output;
        stage_output.gl_Position = gl_Position;
        stage_output.gl_Position.y = -stage_output.gl_Position.y;
        geometry_stream.Append(stage_output);
    }
    geometry_stream.RestartStrip();
}

[maxvertexcount(3)]
void main(point SPIRV_Cross_Input stage_input[1], inout TriangleStream<SPIRV_Cross_Output> geometry_stream)
{
    for (int i = 0; i < 1; i++)
    {
        vPos[i] = stage_input[i].vPos;
    }
    geom_main(stage_input, geometry_stream);
}
