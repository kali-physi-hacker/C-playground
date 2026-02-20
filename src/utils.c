#include "utils.h"
#include <stdint.h> 

int add_int(int a, int b){
    return a + b;
}

void *my_memmove(void *dst, const void *src, size_t n){
    if (dst == src || n == 0) return dst;

    uint8_t *d = (uint8_t *)dst;
    const uint8_t *s = (const uint8_t *)src;

    if (d < s){
        for (size_t i = 0; i < n; i++) d[i] = s[i];
    } else {
        for (size_t i = n; i > 0; i--) d[i-1] = s[i-1];
    }

    return dst;
}
