#pragma once

#include <stdint.h>
#include "java_random.cuh"

struct PerlinNoise
{
    uint8_t d[257];
    uint8_t h2;

    double a;
    double b;
    double c;

    double amplitude;
    double lacunarity;

    double d2;
    double t2;
};

__host__ __device__
void perlinInit(PerlinNoise* noise, JavaRandom* rnd);