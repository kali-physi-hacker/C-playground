#include <stdio.h>
#include <string.h>
#include "utils.h" 


#define ASSERT_TRUE(expr) do { \
    if (!(expr)) { \
        fprintf(stderr, "FAIL: %s:%d: %s\n", __FILE__, __LINE__, #expr);\
        return 1; \
    } \
} while (0) 

static int test_add_int(void){
    ASSERT_TRUE(add_int(2,3) == 5);
    ASSERT_TRUE(add_int(-5,5) == 0);
    return 0;
}

static int test_my_memmove_overlap(void){
    char s[16] = "abcd";
    my_memmove(s + 1, s, strlen(s) + 1);
    ASSERT_TRUE(strcmp(s, "aabcd") == 0);
    return 0;
}

int main(void){
    int failures = 0;

    failures += test_add_int();
    failures += test_my_memmove_overlap();

    if (failures == 0){
        printf("ALL TEST PASSED ✅\n");
        return 0;
    }

    printf("TESTS FAILED ❌ (%d)\n", failures);
    return -1;
}
