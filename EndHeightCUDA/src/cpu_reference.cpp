#include "cpu_reference.h"

extern "C"
{
#include "../cubiomes/biomenoise.h"
}

int cpuEndHeight(uint64_t seed, int x, int z)
{
    EndNoise en;
    SurfaceNoise sn;

    setEndSeed(&en, MC_1_16, seed);
    initSurfaceNoise(&sn, DIM_END, seed);

    return getEndSurfaceHeightFast(&en, &sn, x, z);
}