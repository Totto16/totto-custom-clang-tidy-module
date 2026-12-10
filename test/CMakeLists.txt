find_package(Python3 REQUIRED COMPONENTS Interpreter)

set(LLVM_LIT "${LLVM_TOOLS_BINARY_DIR}/lit")
set(LLVM_EXTERNAL_LIT "${LLVM_LIT}" CACHE STRING "" FORCE)

set(LLVM_SHLIB_DIR "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}")
set(LLVM_PLUGIN_EXT "${CMAKE_SHARED_MODULE_SUFFIX}")

set(PLUGIN_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/..")

include(AddLLVM)

# NOTE: this is the best way to check for some features
if("clangStaticAnalyzerCheckers" IN_LIST CLANG_EXPORTED_TARGETS)
    set(CLANG_TIDY_ENABLE_STATIC_ANALYZER ON)
else()
    set(CLANG_TIDY_ENABLE_STATIC_ANALYZER OFF)
endif()

if("clangTidyCustomModule" IN_LIST CLANG_EXPORTED_TARGETS)
    set(CLANG_TIDY_ENABLE_QUERY_BASED_CUSTOM_CHECKS ON)
else()
    set(CLANG_TIDY_ENABLE_QUERY_BASED_CUSTOM_CHECKS OFF)
endif()

if("clangTidyPlugin" IN_LIST CLANG_EXPORTED_TARGETS)
    set(CLANG_PLUGIN_SUPPORT ON)
else()
    set(CLANG_PLUGIN_SUPPORT OFF)
    message(FATAL_ERROR "We need plugin support for tests")
endif()

llvm_canonicalize_cmake_booleans(
    CLANG_TIDY_ENABLE_STATIC_ANALYZER
    CLANG_TIDY_ENABLE_QUERY_BASED_CUSTOM_CHECKS
    CLANG_PLUGIN_SUPPORT
)

set(SHLIBDIR "${CMAKE_BINARY_DIR}" CACHE STRING "" FORCE)
set(LLVM_SHLIB_OUTPUT_INTDIR ${SHLIBDIR})

find_program(CLANG_TIDY_EXECUTABLE
    NAMES clang-tidy
    HINTS "${LLVM_TOOLS_BINARY_DIR}"
    NO_DEFAULT_PATH
)

if(NOT CLANG_TIDY_EXECUTABLE)
    message(FATAL_ERROR "Could not find clang-tidy for LLVM ${LLVM_VERSION_MAJOR}")
endif()

configure_lit_site_cfg(
    ${CMAKE_CURRENT_SOURCE_DIR}/lit.site.cfg.py.in
    ${CMAKE_CURRENT_BINARY_DIR}/lit.site.cfg.py
    MAIN_CONFIG
    ${CMAKE_CURRENT_SOURCE_DIR}/lit.cfg.py
)

add_lit_testsuite(check-totto "Running tests"
    ${CMAKE_CURRENT_BINARY_DIR}
    DEPENDS ${CLANG_TOOLS_TEST_DEPS}
)

umbrella_lit_testsuite_begin(check-totto)
