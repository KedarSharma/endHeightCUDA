#include <stdio.h>
#include <stdint.h>
#include "biomenoise.h"
#include <omp.h>

int main(void)
{
    const int fixed[][2] = {
        {28,-29},
        {-29,28},
        {0,0},
        {20,0},
        {-20,0}
    };

    const int fixedCount = sizeof(fixed) / sizeof(fixed[0]);

    const int mc = MC_1_16;

    double start = omp_get_wtime();

    int checksum = 0;

    const long long NUM_SEEDS = 1000000;

#pragma omp parallel for reduction(+:checksum) schedule(static)
    for (long long seed = 0; seed < NUM_SEEDS; seed++)
    {
        EndNoise en;
        SurfaceNoise sn;

        setEndSeed(&en, mc, (uint64_t)seed);
        initSurfaceNoise(&sn, DIM_END, (uint64_t)seed);

        for (int i = 0; i < fixedCount; i++)
        {
            checksum += getEndSurfaceHeightFast(
                &en,
                &sn,
                fixed[i][0],
                fixed[i][1]);
        }
    }

    double end = omp_get_wtime();
    double seconds = end - start;

    printf("Checksum = %d\n", checksum);
    printf("Seeds : % .0f\n", (double)NUM_SEEDS);
    printf("Time : % .3f seconds\n", seconds);
    printf("Rate: %.0f seeds/sec\n", (double)NUM_SEEDS / seconds);
    printf("Threads = %d\n", omp_get_max_threads());

    return 0;
}