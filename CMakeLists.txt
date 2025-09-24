cmake_minimum_required(VERSION 4.0)

project(
  ${SKBUILD_PROJECT_NAME}
  VERSION ${SKBUILD_PROJECT_VERSION}
  LANGUAGES CXX)

if (NOT SKBUILD)
  message(WARNING "\
  This CMake file is meant to be executed using 'scikit-build-core'.
  Running it directly will not produce the desired result.
  To install this package, use the command below,
  which will install all necessary build dependencies,
  compile the package in an isolated environment, and then install it.
  =====================================================================
   $ pip install .
  =====================================================================
  ")
endif()

find_program(CCACHE_FOUND ccache)
if(CCACHE_FOUND)
  set(CMAKE_CXX_COMPILER_LAUNCHER ccache)
endif(CCACHE_FOUND)

find_package(Python 3.13
  REQUIRED COMPONENTS Interpreter Development.Module Development.SABIModule)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_POLICY_DEFAULT_CMP0168 NEW)
set(CMAKE_OPTIMIZE_DEPENDENCIES TRUE)

find_package(nanobind CONFIG REQUIRED)

nanobind_add_module(
  _my_ext_impl
  STABLE_ABI
  src/cpp/my_ext.cpp
)

install(TARGETS _my_ext_impl LIBRARY DESTINATION tprs_benchmark)
