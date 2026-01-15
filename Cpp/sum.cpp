// sum.cpp
#include <cstddef>

extern "C" long sum(const int* arr, size_t n) {
    long s = 0;
    for (size_t i = 0; i < n; i++) {
        s += arr[i];
    }
    return s;
}

