find_package(Python3 REQUIRED COMPONENTS Interpreter)

set(LLVM_LIT "${LLVM_TOOLS_BINARY_DIR}/lit")
set(LLVM_EXTERNAL_LIT "${LLVM_LIT}" CACHE STRING "" FORCE)

set(LLVM_SHLIB_DIR "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}")
set(LLVM_PLUGIN_EXT "${CMAKE_SHARED_MODULE_SUFFIX}")

include(AddLLVM)

configure_lit_site_cfg(
    ${CMAKE_CURRENT_SOURCE_DIR}/lit.site.cfg.py.in
    ${CMAKE_CURRENT_BINARY_DIR}/lit.site.cfg.py
    MAIN_CONFIG
    ${CMAKE_CURRENT_SOURCE_DIR}/lit.cfg.py
)

add_lit_testsuite(check-clang-extra "Running tests"
    ${CMAKE_CURRENT_BINARY_DIR}
    DEPENDS ${CLANG_TOOLS_TEST_DEPS}
)

umbrella_lit_testsuite_begin(check-clang-tools)
