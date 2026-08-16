cmake_minimum_required(VERSION 4.4)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

project(aviutl2-au2math
    VERSION 0.1.0
    LANGUAGES CXX
)

include(FetchContent)
FetchContent_Declare(
    aviutl2_sdk_mirror
    GIT_REPOSITORY https://github.com/aviutl2/aviutl2_sdk_mirror.git
    GIT_TAG 5753e971f831ccc27d06e89920914001650d0224
    GIT_SHALLOW FALSE
    SOURCE_SUBDIR cmake-do-not-add
)
FetchContent_MakeAvailable(aviutl2_sdk_mirror)

add_library(aviutl2_sdk INTERFACE)
target_compile_features(aviutl2_sdk INTERFACE cxx_std_20)
target_compile_options(aviutl2_sdk
    INTERFACE
        $<$<CXX_COMPILER_FRONTEND_VARIANT:MSVC>:/utf-8 /EHsc /Zc:__cplusplus>
)
target_compile_definitions(aviutl2_sdk
    INTERFACE
        UNICODE
        _UNICODE
        NOMINMAX
)
target_include_directories(aviutl2_sdk
    INTERFACE
        ${aviutl2_sdk_mirror_SOURCE_DIR}/include
)

add_library(benchmark_module SHARED
    benchmark_module.cpp
)
target_link_libraries(benchmark_module PRIVATE aviutl2_sdk)
set_target_properties(benchmark_module PROPERTIES
    SUFFIX ".mod2"
)
