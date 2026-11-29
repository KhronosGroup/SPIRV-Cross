#version 450

layout(location = 0) in vec4 vIn;
layout(location = 0) out vec4 FragColor;

// Small function called from several sites: stays force-inlined.
float small_func(float x)
{
	return x * 2.0;
}

// Large function called from several sites: emitted as noinline.
vec4 large_func(vec4 v)
{
	vec4 acc = vec4(0.0);
	for (int i = 0; i < 4; i++)
	{
		acc += sin(v * float(i)) * cos(v + float(i));
		acc = acc * 0.5 + fract(v * 3.0 + acc);
		acc += vec4(small_func(acc.x), small_func(acc.y), small_func(acc.z), small_func(acc.w));
	}
	return acc;
}

// Large function called once: stays force-inlined.
vec4 called_once(vec4 v)
{
	return large_func(v) + large_func(v.yzwx) + large_func(v.zwxy);
}

void main()
{
	FragColor = called_once(vIn) + vec4(small_func(vIn.x));
}
