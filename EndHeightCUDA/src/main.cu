#include <cstdio>
#include "java_random.cuh"
#include "kernel.cuh"
#include "cpu_reference.h"
#include "cuda_end/end116.cuh"

int main()
{
    runSquareKernel();

    testEnd116();

    printf("\nCPU Reference:\n");

    printf("Seed 0  : %d\n", cpuEndHeight(0, 0, 0));
    printf("Seed 1  : %d\n", cpuEndHeight(1, 0, 0));
    printf("Seed 2  : %d\n", cpuEndHeight(2, 0, 0));

    JavaRandom rnd;

    jrSetSeed(&rnd, 12345);

    printf("%d\n", jrNextInt(&rnd));
    printf("%.17f\n", jrNextDouble(&rnd));
    printf("%lld\n", jrNextLong(&rnd));

    printf("%d\n", jrNextInt(&rnd));
    printf("%.17f\n", jrNextDouble(&rnd));
    printf("%lld\n", jrNextLong(&rnd));

    return 0;
}
