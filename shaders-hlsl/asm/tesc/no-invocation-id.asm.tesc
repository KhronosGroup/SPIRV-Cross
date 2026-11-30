; SPIR-V
; Version: 1.0
; Generator: Khronos Glslang Reference Front End; 11
; Bound: 79
; Schema: 0
               OpCapability Tessellation
          %1 = OpExtInstImport "GLSL.std.450"
               OpMemoryModel Logical GLSL450
               OpEntryPoint TessellationControl %main "main" %gl_PatchVerticesIn %gl_in %pBounds %gl_TessLevelOuter %gl_TessLevelInner
               OpExecutionMode %main OutputVertices 4
               OpExecutionMode %main Quads
               OpExecutionMode %main SpacingEqual
               OpExecutionMode %main VertexOrderCcw
               OpSource GLSL 450
               OpName %main "main"
               OpName %sum "sum"
               OpName %i "i"
               OpName %gl_PatchVerticesIn "gl_PatchVerticesIn"
               OpName %gl_PerVertex "gl_PerVertex"
               OpMemberName %gl_PerVertex 0 "gl_Position"
               OpMemberName %gl_PerVertex 1 "gl_PointSize"
               OpMemberName %gl_PerVertex 2 "gl_ClipDistance"
               OpMemberName %gl_PerVertex 3 "gl_CullDistance"
               OpName %gl_in "gl_in"
               OpName %level "level"
               OpName %pBounds "pBounds"
               OpName %gl_TessLevelOuter "gl_TessLevelOuter"
               OpName %gl_TessLevelInner "gl_TessLevelInner"
               OpDecorate %gl_PatchVerticesIn BuiltIn PatchVertices
               OpDecorate %gl_PerVertex Block
               OpMemberDecorate %gl_PerVertex 0 BuiltIn Position
               OpMemberDecorate %gl_PerVertex 1 BuiltIn PointSize
               OpMemberDecorate %gl_PerVertex 2 BuiltIn ClipDistance
               OpMemberDecorate %gl_PerVertex 3 BuiltIn CullDistance
               OpDecorate %pBounds Patch
               OpDecorate %pBounds Location 0
               OpDecorate %gl_TessLevelOuter BuiltIn TessLevelOuter
               OpDecorate %gl_TessLevelOuter Patch
               OpDecorate %gl_TessLevelInner BuiltIn TessLevelInner
               OpDecorate %gl_TessLevelInner Patch
       %void = OpTypeVoid
          %3 = OpTypeFunction %void
      %float = OpTypeFloat 32
    %v4float = OpTypeVector %float 4
%_ptr_Function_v4float = OpTypePointer Function %v4float
    %float_0 = OpConstant %float 0
         %11 = OpConstantComposite %v4float %float_0 %float_0 %float_0 %float_0
        %int = OpTypeInt 32 1
%_ptr_Function_int = OpTypePointer Function %int
      %int_0 = OpConstant %int 0
%_ptr_Input_int = OpTypePointer Input %int
%gl_PatchVerticesIn = OpVariable %_ptr_Input_int Input
       %bool = OpTypeBool
       %uint = OpTypeInt 32 0
     %uint_1 = OpConstant %uint 1
%_arr_float_uint_1 = OpTypeArray %float %uint_1
%gl_PerVertex = OpTypeStruct %v4float %float %_arr_float_uint_1 %_arr_float_uint_1
    %uint_32 = OpConstant %uint 32
%_arr_gl_PerVertex_uint_32 = OpTypeArray %gl_PerVertex %uint_32
%_ptr_Input__arr_gl_PerVertex_uint_32 = OpTypePointer Input %_arr_gl_PerVertex_uint_32
      %gl_in = OpVariable %_ptr_Input__arr_gl_PerVertex_uint_32 Input
%_ptr_Input_v4float = OpTypePointer Input %v4float
      %int_1 = OpConstant %int 1
%_ptr_Function_float = OpTypePointer Function %float
    %v3float = OpTypeVector %float 3
    %float_1 = OpConstant %float 1
   %float_64 = OpConstant %float 64
%_ptr_Output_v4float = OpTypePointer Output %v4float
    %pBounds = OpVariable %_ptr_Output_v4float Output
     %uint_4 = OpConstant %uint 4
%_arr_float_uint_4 = OpTypeArray %float %uint_4
%_ptr_Output__arr_float_uint_4 = OpTypePointer Output %_arr_float_uint_4
%gl_TessLevelOuter = OpVariable %_ptr_Output__arr_float_uint_4 Output
%_ptr_Output_float = OpTypePointer Output %float
      %int_2 = OpConstant %int 2
      %int_3 = OpConstant %int 3
     %uint_2 = OpConstant %uint 2
%_arr_float_uint_2 = OpTypeArray %float %uint_2
%_ptr_Output__arr_float_uint_2 = OpTypePointer Output %_arr_float_uint_2
%gl_TessLevelInner = OpVariable %_ptr_Output__arr_float_uint_2 Output
       %main = OpFunction %void None %3
          %5 = OpLabel
        %sum = OpVariable %_ptr_Function_v4float Function
          %i = OpVariable %_ptr_Function_int Function
      %level = OpVariable %_ptr_Function_float Function
               OpStore %sum %11
               OpStore %i %int_0
               OpBranch %16
         %16 = OpLabel
               OpLoopMerge %18 %19 None
               OpBranch %20
         %20 = OpLabel
         %21 = OpLoad %int %i
         %24 = OpLoad %int %gl_PatchVerticesIn
         %26 = OpSLessThan %bool %21 %24
               OpBranchConditional %26 %17 %18
         %17 = OpLabel
         %35 = OpLoad %int %i
         %37 = OpAccessChain %_ptr_Input_v4float %gl_in %35 %int_0
         %38 = OpLoad %v4float %37
         %39 = OpLoad %v4float %sum
         %40 = OpFAdd %v4float %39 %38
               OpStore %sum %40
               OpBranch %19
         %19 = OpLabel
         %41 = OpLoad %int %i
         %43 = OpIAdd %int %41 %int_1
               OpStore %i %43
               OpBranch %16
         %18 = OpLabel
         %47 = OpLoad %v4float %sum
         %48 = OpVectorShuffle %v3float %47 %47 0 1 2
         %49 = OpExtInst %float %1 Length %48
         %52 = OpExtInst %float %1 FClamp %49 %float_1 %float_64
               OpStore %level %52
         %55 = OpLoad %v4float %sum
               OpStore %pBounds %55
         %60 = OpLoad %float %level
         %62 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_0
               OpStore %62 %60
         %63 = OpLoad %float %level
         %64 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_1
               OpStore %64 %63
         %66 = OpLoad %float %level
         %67 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_2
               OpStore %67 %66
         %69 = OpLoad %float %level
         %70 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_3
               OpStore %70 %69
         %75 = OpLoad %float %level
         %76 = OpAccessChain %_ptr_Output_float %gl_TessLevelInner %int_0
               OpStore %76 %75
         %77 = OpLoad %float %level
         %78 = OpAccessChain %_ptr_Output_float %gl_TessLevelInner %int_1
               OpStore %78 %77
               OpReturn
               OpFunctionEnd
