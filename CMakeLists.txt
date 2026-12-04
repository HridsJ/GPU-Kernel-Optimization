cmake_minimum_required(VERSION 3.19)
project(SGEMM_CUDA LANGUAGES CXX CUDA)

find_package(CUDAToolkit REQUIRED)
add_executable(sgemm sgemm.cu src/runner.cu)
target_include_directories(sgemm PRIVATE src)
target_link_libraries(sgemm PRIVATE CUDA::cudart CUDA::cublas)
set_target_properties(sgemm PROPERTIES CUDA_STANDARD 17 CUDA_STANDARD_REQUIRED YES)
