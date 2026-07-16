cmake_minimum_required(VERSION 3.20)

project(EndHeightCUDA LANGUAGES CXX CUDA)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CUDA_STANDARD 20)

find_package(CUDAToolkit REQUIRED)

add_executable(EndHeightCUDA
    src/main.cu
    src/kernel.cu
    src/cpu_reference.cpp
)

set_target_properties(EndHeightCUDA PROPERTIES
    CUDA_SEPARABLE_COMPILATION ON
)

target_link_libraries(EndHeightCUDA PRIVATE CUDA::cudart)