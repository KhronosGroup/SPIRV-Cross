; SPIR-V
; Version: 1.0
; Generator: Khronos Glslang Reference Front End; 11
; Bound: 89
; Schema: 0
               OpCapability Tessellation
          %1 = OpExtInstImport "GLSL.std.450"
               OpMemoryModel Logical GLSL450
               OpEntryPoint TessellationControl %main "main" %gl_InvocationID %vOut %vIn %gl_TessLevelOuter %gl_TessLevelInner
               OpExecutionMode %main OutputVertices 3
               OpExecutionMode %main Triangles
               OpExecutionMode %main SpacingEqual
               OpExecutionMode %main VertexOrderCcw
               OpSource GLSL 450
               OpName %main "main"
               OpName %scalar "scalar"
               OpName %arr "arr"
               OpName %S "S"
               OpMemberName %S 0 "a"
               OpMemberName %S 1 "b"
               OpName %s "s"
               OpName %gl_InvocationID "gl_InvocationID"
               OpName %vOut "vOut"
               OpName %vIn "vIn"
               OpName %gl_TessLevelOuter "gl_TessLevelOuter"
               OpName %gl_TessLevelInner "gl_TessLevelInner"
               OpDecorate %gl_InvocationID BuiltIn InvocationId
               OpDecorate %vOut Location 0
               OpDecorate %vIn Location 0
               OpDecorate %gl_TessLevelOuter BuiltIn TessLevelOuter
               OpDecorate %gl_TessLevelOuter Patch
               OpDecorate %gl_TessLevelInner BuiltIn TessLevelInner
               OpDecorate %gl_TessLevelInner Patch
       %void = OpTypeVoid
          %3 = OpTypeFunction %void
      %float = OpTypeFloat 32
%_ptr_Private_float = OpTypePointer Private %float
    %float_1 = OpConstant %float 1
       %uint = OpTypeInt 32 0
     %uint_2 = OpConstant %uint 2
%_arr_float_uint_2 = OpTypeArray %float %uint_2
%_ptr_Private__arr_float_uint_2 = OpTypePointer Private %_arr_float_uint_2
    %float_2 = OpConstant %float 2
         %16 = OpConstantComposite %_arr_float_uint_2 %float_1 %float_2
    %v2float = OpTypeVector %float 2
          %S = OpTypeStruct %float %v2float
%_ptr_Private_S = OpTypePointer Private %S
    %float_3 = OpConstant %float 3
         %22 = OpConstantComposite %v2float %float_2 %float_3
         %23 = OpConstantComposite %S %float_1 %22
        %int = OpTypeInt 32 1
%_ptr_Input_int = OpTypePointer Input %int
%gl_InvocationID = OpVariable %_ptr_Input_int Input
      %int_1 = OpConstant %int 1
      %int_0 = OpConstant %int 0
    %v4float = OpTypeVector %float 4
     %uint_3 = OpConstant %uint 3
%_arr_v4float_uint_3 = OpTypeArray %v4float %uint_3
%_ptr_Output__arr_v4float_uint_3 = OpTypePointer Output %_arr_v4float_uint_3
       %vOut = OpVariable %_ptr_Output__arr_v4float_uint_3 Output
    %uint_32 = OpConstant %uint 32
%_arr_v4float_uint_32 = OpTypeArray %v4float %uint_32
%_ptr_Input__arr_v4float_uint_32 = OpTypePointer Input %_arr_v4float_uint_32
        %vIn = OpVariable %_ptr_Input__arr_v4float_uint_32 Input
%_ptr_Input_v4float = OpTypePointer Input %v4float
%_ptr_Output_v4float = OpTypePointer Output %v4float
      %int_2 = OpConstant %int 2
       %bool = OpTypeBool
     %uint_4 = OpConstant %uint 4
%_arr_float_uint_4 = OpTypeArray %float %uint_4
%_ptr_Output__arr_float_uint_4 = OpTypePointer Output %_arr_float_uint_4
%gl_TessLevelOuter = OpVariable %_ptr_Output__arr_float_uint_4 Output
%_ptr_Output_float = OpTypePointer Output %float
     %uint_0 = OpConstant %uint 0
%_ptr_Output__arr_float_uint_2 = OpTypePointer Output %_arr_float_uint_2
%gl_TessLevelInner = OpVariable %_ptr_Output__arr_float_uint_2 Output
     %scalar = OpVariable %_ptr_Private_float Private %float_1
        %arr = OpVariable %_ptr_Private__arr_float_uint_2 Private %16
          %s = OpVariable %_ptr_Private_S Private %23
       %main = OpFunction %void None %3
          %5 = OpLabel
         %24 = OpLoad %float %scalar
         %25 = OpFAdd %float %24 %float_1
               OpStore %scalar %25
         %29 = OpLoad %int %gl_InvocationID
         %31 = OpBitwiseAnd %int %29 %int_1
         %32 = OpAccessChain %_ptr_Private_float %arr %31
         %33 = OpLoad %float %32
         %34 = OpFAdd %float %33 %float_1
         %35 = OpAccessChain %_ptr_Private_float %arr %31
               OpStore %35 %34
         %37 = OpAccessChain %_ptr_Private_float %s %int_0
         %38 = OpLoad %float %37
         %39 = OpFAdd %float %38 %float_1
         %40 = OpAccessChain %_ptr_Private_float %s %int_0
               OpStore %40 %39
         %46 = OpLoad %int %gl_InvocationID
         %51 = OpLoad %int %gl_InvocationID
         %53 = OpAccessChain %_ptr_Input_v4float %vIn %51
         %54 = OpLoad %v4float %53
         %55 = OpLoad %float %scalar
         %56 = OpVectorTimesScalar %v4float %54 %55
         %58 = OpAccessChain %_ptr_Output_v4float %vOut %46
               OpStore %58 %56
         %59 = OpLoad %int %gl_InvocationID
         %62 = OpIEqual %bool %59 %int_2
               OpSelectionMerge %64 None
               OpBranchConditional %62 %63 %64
         %63 = OpLabel
         %69 = OpLoad %float %scalar
         %71 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_0
               OpStore %71 %69
         %72 = OpAccessChain %_ptr_Private_float %arr %int_0
         %73 = OpLoad %float %72
         %74 = OpAccessChain %_ptr_Private_float %arr %int_1
         %75 = OpLoad %float %74
         %76 = OpFAdd %float %73 %75
         %77 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_1
               OpStore %77 %76
         %78 = OpAccessChain %_ptr_Private_float %s %int_0
         %79 = OpLoad %float %78
         %81 = OpAccessChain %_ptr_Private_float %s %int_1 %uint_0
         %82 = OpLoad %float %81
         %83 = OpFAdd %float %79 %82
         %84 = OpAccessChain %_ptr_Output_float %gl_TessLevelOuter %int_2
               OpStore %84 %83
         %87 = OpLoad %float %scalar
         %88 = OpAccessChain %_ptr_Output_float %gl_TessLevelInner %int_0
               OpStore %88 %87
               OpBranch %64
         %64 = OpLabel
               OpReturn
               OpFunctionEnd
