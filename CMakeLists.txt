cmake_minimum_required(VERSION 3.20)
project(TottoTidyModuleStandalone LANGUAGES CXX)

find_package(LLVM REQUIRED CONFIG)
find_package(Clang REQUIRED CONFIG)

add_library(TottoTidyModuleStandalone MODULE
    src/TottoTidyModule.cpp

    src/FunctionPassingTypeCheck.cpp
    src/UseFixedWidthTypesVarCheck.cpp
    src/ConstCorrectnessCheckC.cpp
)

target_include_directories(TottoTidyModuleStandalone PRIVATE
    ${LLVM_INCLUDE_DIRS}
    ${CLANG_INCLUDE_DIRS}
)

target_compile_features(TottoTidyModuleStandalone PRIVATE cxx_std_17)

target_link_libraries(TottoTidyModuleStandalone PRIVATE
    clangTidy
    clangTidyUtils
)
