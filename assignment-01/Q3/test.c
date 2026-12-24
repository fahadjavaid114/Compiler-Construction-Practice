// Sample test program
int factorial(int n) {
    if (n <= 1)
        return 1;
    else
        return n * factorial(n - 1);
}

void main() {
    int num = 5;
    float result = 2.5;
    /* Calculate factorial */
    int fact = factorial(num);
}
