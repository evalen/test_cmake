cmake_minimum_required(VERSION 3.31)
project(TestCMake LANGUAGES C CXX Fortran)

# Top-level project file. Configure toolchain when invoking cmake with:
#   cmake -S . -B build -G "Visual Studio 17 2022" -DCMAKE_TOOLCHAIN_FILE=cmake/intel-oneapi-toolchain.cmake

message(STATUS "Configured project: ${PROJECT_NAME}")

# Options for MKL linking. Keep MKL optional so CI or users without oneAPI can
# still configure/build the project by setting -DUSE_MKL=ON locally.
option(USE_MKL "Enable linking against Intel MKL" OFF)
set(MKL_LINK "dynamic" CACHE STRING "MKL linking mode: dynamic or static")
set_property(CACHE MKL_LINK PROPERTY STRINGS dynamic static)
set(MKL_INTERFACE "intel_ilp64" CACHE STRING "MKL interface: intel_ilp64 or intel_lp64")
set_property(CACHE MKL_INTERFACE PROPERTY STRINGS intel_ilp64 intel_lp64)

if(USE_MKL)
	message(STATUS "USE_MKL=ON, attempting to find MKL (requires oneAPI/Intel MKL)")
	set(MKL_LINK ${MKL_LINK} CACHE STRING "MKL linking mode")
	set(MKL_INTERFACE ${MKL_INTERFACE} CACHE STRING "MKL interface")
	find_package(MKL CONFIG REQUIRED)
	message(STATUS "Found MKL_VERSION: ${MKL_VERSION}")
endif()

add_executable(main src/main.c)
if(USE_MKL)
	target_link_libraries(main PRIVATE MKL::MKL)
	message(STATUS "Linked target 'main' with MKL::MKL")
else()
	message(STATUS "Building 'main' without MKL (USE_MKL=OFF)")
endif()
