; SPIR-V
; Version: 1.0
; Generator: Khronos Glslang Reference Front End; 11
; Bound: 66
; Schema: 0
               OpCapability Tessellation
          %1 = OpExtInstImport "GLSL.std.450"
               OpMemoryModel Logical GLSL450
               OpEntryPoint TessellationControl %main "main" %vOut %gl_InvocationID %vIn %gl_TessLevelOuter %gl_TessLevelInner
               OpExecutionMode %main OutputVertices 3
OpExecutionMode %main Triangles
OpExecutionMode %main SpacingEqual
OpExecutionMode %main VertexOrderCcw
               OpSource GLSL 450
               OpName %main "main"
               OpName %vOut "vOut"
               OpName %gl_InvocationID "gl_InvocationID"
               OpName %vIn "vIn"
               OpName %L "L"
               OpName %gl_TessLevelOuter "gl_TessLevelOuter"
               OpName %gl_TessLevelInner "gl_TessLevelInner"
               OpDecorate %vOut Location 0
               OpDecorate %gl_InvocationID BuiltIn InvocationId
               OpDecorate %vIn Location 0
               OpDecorate %gl_TessLevelOuter BuiltIn TessLevelOuter
               OpDecorate %gl_TessLevelOuter Patch
               OpDecorate %gl_TessLevelInner BuiltIn TessLevelInner
               OpDecorate %gl_TessLevelInner Patch
       %void = OpTypeVoid
          %3 = OpTypeFunction %void
      %float = OpTypeFloat 32
    %v4float = OpTypeVector %float 4
       %uint = OpTypeInt 32 0
     %uint_3 = OpConstant %uint 3
%_arr_v4float_uint_3 = OpTypeArray %v4float %uint_3
%_ptr_Output__arr_v4float_uint_3 = OpTypePointer Output %_arr_v4float_uint_3
       %vOut = OpVariable %_ptr_Output__arr_v4float_uint_3 Output
        %int = OpTypeInt 32 1
%_ptr_Input_int = OpTypePointer Input %int
%gl_InvocationID = OpVariable %_ptr_Input_int Input
    %uint_32 = OpConstant %uint 32
%_arr_v4float_uint_32 = OpTypeArray %v4float %uint_32
%_ptr_Input__arr_v4float_uint_32 = OpTypePointer Input %_arr_v4float_uint_32
        %vIn = OpVariable %_ptr_Input__arr_v4float_uint_32 Input
%_ptr_Input_v4float = OpTypePointer Input %v4float
%_ptr_Output_v4float = OpTypePointer Output %v4float
    %float_2 = OpConstant %float 2
     %uint_2 = OpConstant %uint 2
     %uint_4 = OpConstant %uint 4
     %uint_0 = OpConstant %uint 0
      %int_0 = OpConstant %int 0
       %bool = OpTypeBool
%_ptr_Function_float = OpTypePointer Function %float
      %int_1 = OpConstant %int 1
%_ptr_Output_float = OpTypePointer Output %float
      %int_2 = OpConstant %int 2
%_arr_float_uint_4 = OpTypeArray %float %uint_4
%_ptr_Output__arr_float_uint_4 = OpTypePointer Output %_arr_float_uint_4
%gl_TessLevelOuter = OpVariable %_ptr_Output__arr_float_uint_4 Output
%_arr_float_uint_2 = OpTypeArray %float %uint_2
%_ptr_Output__arr_float_uint_2 = OpTypePointer Output %_arr_float_uint_2
%gl_TessLevelInner = OpVariable %_ptr_Output__arr_float_uint_2 Output
       %main = OpFunction %void None %3
          %5 = OpLabel
          %L = OpVariable %_ptr_Function_float Function
         %16 = OpLoad %int %gl_InvocationID
         %21 = OpLoad %int %gl_InvocationID
         %23 = OpAccessChain %_ptr_Input_v4float %vIn %21
         %24 = OpLoad %v4float %23
         %26 = OpAccessChain %_ptr_Output_v4float %vOut %16
               OpStore %26 %24
         %27 = OpLoad %int %gl_InvocationID
         %29 = OpAccessChain %_ptr_Output_v4float %vOut %27
         %30 = OpLoad %v4float %29
         %31 = OpVectorTimesScalar %v4float %30 %float_2
         %32 = OpAccessChain %_ptr_Output_v4float %vOut %27
               OpStore %32 %31
               OpControlBarrier %uint_2 %uint_4 %uint_0
         %36 = OpLoad %int %gl_InvocationID
         %39 = OpIEqual %bool %36 %int_0
               OpSelectionMerge %41 None
               OpBranchConditional %39 %40 %41
         %40 = OpLabel
         %46 = OpAccessChain %_ptr_Output_float %vOut %int_1 %uint_0
         %47 = OpLoad %float %46
         %49 = OpAccessChain %_ptr_Output_float %vOut %int_2 %uint_0
         %50 = OpLoad %float %49
         %51 = OpFAdd %float %47 %50
               OpStore %L %51
         %55 = OpLoad %float %L
         %56 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_0
               OpStore %56 %55
         %57 = OpLoad %float %L
         %58 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_1
               OpStore %58 %57
         %59 = OpLoad %float %L
         %60 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_2
               OpStore %60 %59
         %64 = OpLoad %float %L
         %65 = OpAccessChain %_ptr_Output_float %gl_TessLevelInner %int_0
               OpStore %65 %64
               OpBranch %41
         %41 = OpLabel
               OpReturn
               OpFunctionEnd

