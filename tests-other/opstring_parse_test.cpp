#include "spirv_parser.hpp"
#include <stdio.h>
#include <vector>

using namespace SPIRV_CROSS_NAMESPACE;

#ifndef SPIRV_CROSS_EXCEPTIONS_TO_ASSERTIONS
static bool throws_compiler_error(const std::vector<uint32_t> &spirv)
{
	try
	{
		Parser parser(spirv);
		parser.parse();
	}
	catch (const CompilerError &)
	{
		return true;
	}
	return false;
}
#endif

int main()
{
#ifndef SPIRV_CROSS_EXCEPTIONS_TO_ASSERTIONS
	const std::vector<uint32_t> one_word_opstring = {
		spv::MagicNumber,
		0x00010600u,
		0u,
		2u,
		0u,
		(1u << 16) | spv::OpString,
	};
	if (!throws_compiler_error(one_word_opstring))
	{
		fprintf(stderr, "Expected CompilerError for 1-word OpString.\n");
		return 1;
	}

	const std::vector<uint32_t> two_word_opstring = {
		spv::MagicNumber,
		0x00010600u,
		0u,
		2u,
		0u,
		(2u << 16) | spv::OpString,
		1u,
	};
	if (!throws_compiler_error(two_word_opstring))
	{
		fprintf(stderr, "Expected CompilerError for 2-word OpString.\n");
		return 1;
	}
#endif
	return 0;
}
