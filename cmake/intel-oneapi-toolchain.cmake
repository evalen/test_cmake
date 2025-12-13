# Intel oneAPI toolchain for C++ and Fortran
# Save this file as cmake/intel-oneapi-toolchain.cmake and pass it via
# -DCMAKE_TOOLCHAIN_FILE=cmake/intel-oneapi-toolchain.cmake

# Initialize compilers (locate full paths when possible)
# Try to find Intel oneAPI compiler executables; prefer ONEAPI_ROOT if set.
if(NOT DEFINED CMAKE_C_COMPILER)
  find_program(ICX_EXECUTABLE icx HINTS "$ENV{ONEAPI_ROOT}/compiler/latest/bin" "$ENV{ONEAPI_ROOT}/compiler/latest/windows/bin" PATHS ENV PATH)
  if(ICX_EXECUTABLE)
    set(CMAKE_C_COMPILER "${ICX_EXECUTABLE}" CACHE FILEPATH "C compiler")
    message(STATUS "Found icx: ${ICX_EXECUTABLE}")
  endif()
endif()

if(NOT DEFINED CMAKE_CXX_COMPILER)
  find_program(ICPX_EXECUTABLE icpx HINTS "$ENV{ONEAPI_ROOT}/compiler/latest/bin" "$ENV{ONEAPI_ROOT}/compiler/latest/windows/bin" PATHS ENV PATH)
  if(ICPX_EXECUTABLE)
    set(CMAKE_CXX_COMPILER "${ICPX_EXECUTABLE}" CACHE FILEPATH "CXX compiler")
    message(STATUS "Found icpx: ${ICPX_EXECUTABLE}")
  endif()
endif()

if(NOT DEFINED CMAKE_Fortran_COMPILER)
  find_program(IFX_EXECUTABLE ifx HINTS "$ENV{ONEAPI_ROOT}/compiler/latest/bin" "$ENV{ONEAPI_ROOT}/compiler/latest/windows/bin" PATHS ENV PATH)
  if(IFX_EXECUTABLE)
    set(CMAKE_Fortran_COMPILER "${IFX_EXECUTABLE}" CACHE FILEPATH "Fortran compiler")
    message(STATUS "Found ifx: ${IFX_EXECUTABLE}")
  endif()
endif()

# Ensure position-independent code for libraries
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

# Configure oneAPI root and prefix path (requires ONEAPI_ROOT environment variable)
set(ONEAPI_ROOT $ENV{ONEAPI_ROOT})
if(ONEAPI_ROOT)
  set(CMAKE_PREFIX_PATH "${ONEAPI_ROOT}/compiler/latest/windows/compiler/lib/intel64_win" ${CMAKE_PREFIX_PATH})
endif()

# Add MKL and oneAPI library prefixes so `find_package(MKL CONFIG)` can locate
# MKL's config files. Adjust paths if your installation differs.
if(ONEAPI_ROOT)
  list(APPEND CMAKE_PREFIX_PATH
    "${ONEAPI_ROOT}/mkl/latest"
    "${ONEAPI_ROOT}/mkl/latest/windows"
    "${ONEAPI_ROOT}/mkl/latest/windows/lib"
    "${ONEAPI_ROOT}/mkl/latest/windows/lib/intel64"
  )
  message(STATUS "Added MKL prefixes to CMAKE_PREFIX_PATH: ${ONEAPI_ROOT}/mkl/latest")
endif()

# NOTE: Do NOT call `target_link_libraries()` from a toolchain file; instead
# call `find_package(MKL CONFIG REQUIRED)` and link `MKL::MKL` from your
# project's `CMakeLists.txt` so targets are known.
