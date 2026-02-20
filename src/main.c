#include <stdio.h>
#include <string.h>
#include "utils.h"


int main(void){
    printf("C Playground\n");

    printf("add_int(10, 32) = %d\n", add_int(10, 32));

    char buf[32] = "Hello world";
    my_memmove(buf + 1, buf, strlen(buf) + 1);
    printf("memmove overlap: %s\n", buf);

    return 0;
}
