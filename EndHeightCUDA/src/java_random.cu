#include "java_random.cuh"

constexpr uint64_t MULT = 0x5DEECE66DULL;
constexpr uint64_t ADD = 0xBULL;
constexpr uint64_t MASK = (1ULL << 48) - 1;

__host__ __device__
void jrSetSeed(JavaRandom* rnd, uint64_t seed)
{
    rnd->seed = (seed ^ MULT) & MASK;
}

__host__ __device__
int jrNext(JavaRandom* rnd, int bits)
{
    rnd->seed = (rnd->seed * MULT + ADD) & MASK;
    return (int)(rnd->seed >> (48 - bits));
}

__host__ __device__
int jrNextInt(JavaRandom* rnd)
{
    return jrNext(rnd, 32);
}

__host__ __device__
int64_t jrNextLong(JavaRandom* rnd)
{
    return ((int64_t)jrNext(rnd, 32) << 32)
        | (uint32_t)jrNext(rnd, 32);
}

__host__ __device__
float jrNextFloat(JavaRandom* rnd)
{
    return jrNext(rnd, 24) / ((float)(1 << 24));
}

__host__ __device__
double jrNextDouble(JavaRandom* rnd)
{
    uint64_t hi = (uint64_t)jrNext(rnd, 26);
    uint64_t lo = (uint64_t)jrNext(rnd, 27);

    return ((hi << 27) + lo) / (double)(1ULL << 53);
}