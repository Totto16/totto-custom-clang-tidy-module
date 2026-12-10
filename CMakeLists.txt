cmake_minimum_required(VERSION 3.20)
project(TottoTidyModuleStandalone LANGUAGES CXX C)

find_package("LLVM" REQUIRED CONFIG)
find_package("Clang" REQUIRED CONFIG)

if(LLVM_VERSION_MAJOR LESS 22)
    message(FATAL_ERROR "only llvm >= 22 supported")
elseif(LLVM_VERSION_MAJOR GREATER_EQUAL 24)
    # #TODO: note, 24 errors because os some MLIR things
    # set(LLVM_OMIT_EXPORTS_FROM_CONFIG ON)
    message(FATAL_ERROR "only llvm < 24 supported")
endif()

set(PLUGIN_NAME "TottoTidyModule-llvm${LLVM_VERSION_MAJOR}")

add_library(TottoTidyModule MODULE
    "src/TottoTidyModule.cpp"

    "src/FunctionPassingTypeCheck.cpp"
    "src/UseFixedWidthTypesVarCheck.cpp"
    "src/ConstCorrectnessCheckC.cpp"
)

set_target_properties(TottoTidyModule PROPERTIES
    PREFIX ""
    OUTPUT_NAME "TottoTidyModule"
)

target_include_directories(TottoTidyModule PRIVATE
    ${LLVM_INCLUDE_DIRS}
    ${CLANG_INCLUDE_DIRS}
)

target_compile_features(TottoTidyModule PRIVATE cxx_std_17)

# target_link_libraries(TottoTidyModule PRIVATE
# "clangTidy"
# "clangTidyUtils"
# )
target_compile_definitions(TottoTidyModule PRIVATE
    LLVM_VERSION_MAJOR=${LLVM_VERSION_MAJOR}
)

enable_testing()

add_subdirectory("test")
