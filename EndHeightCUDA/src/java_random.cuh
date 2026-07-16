#pragma once

#include <stdint.h>

struct JavaRandom
{
    uint64_t seed;
};

__host__ __device__
void jrSetSeed(JavaRandom* rnd, uint64_t seed);

__host__ __device__
int jrNext(JavaRandom* rnd, int bits);

__host__ __device__
int jrNextInt(JavaRandom* rnd);

__host__ __device__
int64_t jrNextLong(JavaRandom* rnd);

__host__ __device__
float jrNextFloat(JavaRandom* rnd);

__host__ __device__
double jrNextDouble(JavaRandom* rnd);

__host__ __device__
inline int nextInt(JavaRandom* rnd)
{
    return jrNextInt(rnd);
}

__host__ __device__
inline double nextDouble(JavaRandom* rnd)
{
    return jrNextDouble(rnd);
}

__host__ __device__
inline int nextInt(JavaRandom* rnd, int bound)
{
    if ((bound & -bound) == bound)
        return (int)((bound * (int64_t)jrNext(rnd, 31)) >> 31);

    int bits, val;
    do
    {
        bits = jrNext(rnd, 31);
        val = bits % bound;
    } while (bits - val + (bound - 1) < 0);

    return val;
}