#include <stdio.h>

extern int intalize(void);
int main(){
    int sum = intalize();

    printf("The sum of the assembly array is: %d", sum);
    printf("\n");
    
    return 0;
}