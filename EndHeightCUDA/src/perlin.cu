#include "perlin.cuh"

#include <math.h>

__host__ __device__
void perlinInit(PerlinNoise* noise, JavaRandom* rnd)
{
    noise->a = nextDouble(rnd) * 256.0;
    noise->b = nextDouble(rnd) * 256.0;
    noise->c = nextDouble(rnd) * 256.0;

    noise->amplitude = 1.0;
    noise->lacunarity = 1.0;

    for (int i = 0; i < 256; i++)
        noise->d[i] = (uint8_t)i;

    for (int i = 0; i < 256; i++)
    {
        int j = nextInt(rnd, 256 - i) + i;

        uint8_t t = noise->d[i];
        noise->d[i] = noise->d[j];
        noise->d[j] = t;
    }

    noise->d[256] = noise->d[0];

    double i2 = floor(noise->b);

    noise->h2 = (uint8_t)i2;
    noise->d2 = noise->b - i2;

    double x = noise->d2;

    noise->t2 =
        x * x * x *
        (x * (x * 6.0 - 15.0) + 10.0);
}