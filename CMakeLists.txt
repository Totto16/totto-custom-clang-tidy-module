cmake_minimum_required(VERSION 3.20)
project(TottoTidyModuleStandalone LANGUAGES CXX C)

find_package("LLVM" REQUIRED CONFIG)
find_package("Clang" REQUIRED)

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

target_link_libraries(TottoTidyModule PRIVATE
    "clangTidy"
    "clangTidyUtils"
)

enable_testing()

add_subdirectory("test")
