#include <stdio.h>

int sum_array(int arr[])
{
    int i, total = 0;
    int size = sizeof(arr) / sizeof(arr[0]);

    for (i = 0; i < size; i++)
        total += arr[i];
    return total;
}

int main(void)
{
    int numbers[] = {1, 2, 3, 4, 5, 6};

    printf("Sum: %d\n", sum_array(numbers));
    return 0;
}
