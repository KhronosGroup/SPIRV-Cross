OpCapability Shader
OpMemoryModel Logical GLSL450
OpEntryPoint Fragment %main "main" %src %dst
OpExecutionMode %main OriginUpperLeft
OpSource GLSL 450
OpName %src "sourceValue"
OpName %slot "_input"
OpName %dst "result"
OpName %loaded "input"
OpName %product "linear"
OpName %sum "half"
OpName %squared "threadgroup"
OpName %total "gl_total"
OpDecorate %src Flat
OpDecorate %src Location 0
OpDecorate %dst Location 0
%void = OpTypeVoid
%fn = OpTypeFunction %void
%uint = OpTypeInt 32 0
%vec4 = OpTypeVector %uint 4
%in = OpTypePointer Input %uint
%out = OpTypePointer Output %vec4
%local = OpTypePointer Function %uint
%one = OpConstant %uint 1
%src = OpVariable %in Input
%dst = OpVariable %out Output
%main = OpFunction %void None %fn
%label = OpLabel
%slot = OpVariable %local Function
%initial = OpLoad %uint %src
OpStore %slot %initial
%loaded = OpLoad %uint %slot
OpStore %slot %one
%product = OpIMul %uint %loaded %loaded
%sum = OpIAdd %uint %product %product
%squared = OpIMul %uint %sum %sum
%total = OpIAdd %uint %squared %squared
%color = OpCompositeConstruct %vec4 %product %sum %total %total
OpStore %dst %color
OpReturn
OpFunctionEnd
