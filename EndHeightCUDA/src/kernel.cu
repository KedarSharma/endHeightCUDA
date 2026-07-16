#include "kernel.cuh"

#include <cstdio>
#include <cuda_runtime.h>

__global__
void squareKernel(int* out)
{
    int id = blockIdx.x * blockDim.x + threadIdx.x;
    out[id] = id * id;
}

void runSquareKernel()
{
    int gpuDevice;
    cudaGetDevice(&gpuDevice);

    cudaDeviceProp prop;
    cudaGetDeviceProperties(&prop, gpuDevice);

    printf("GPU: %s\n", prop.name);
    printf("Compute Capability: %d.%d\n\n",
        prop.major,
        prop.minor);

    constexpr int N = 16;

    int host[N];
    int* deviceMem = nullptr;

    cudaMalloc(&deviceMem, sizeof(host));

    squareKernel << <1, N >> > (deviceMem);

    cudaDeviceSynchronize();

    cudaMemcpy(host,
        deviceMem,
        sizeof(host),
        cudaMemcpyDeviceToHost);

    cudaFree(deviceMem);

    for (int i = 0; i < N; i++)
        printf("%2d -> %3d\n", i, host[i]);
}