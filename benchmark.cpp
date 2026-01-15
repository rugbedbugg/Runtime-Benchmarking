#include <chrono>
#include <iostream>
#include <vector>

extern "C" long sum(const int* arr, size_t n);

int main() {
    constexpr size_t N = 10'000'000;
    std::vector<int> arr(N);

    for (size_t i = 0; i < N; ++i)
        arr[i] = i & 255;

    // Warm-up [Avoid cold-cache effects]
    for (int i = 0; i < 5; ++i)
        sum(arr.data(), arr.size());

    auto start = std::chrono::high_resolution_clock::now();
    long result = sum(arr.data(), arr.size());
    auto end = std::chrono::high_resolution_clock::now();

    std::chrono::duration<double, std::micro> elapsed = end - start;

    std::cout << "Result: " << result << "\n";
    std::cout << "Time (µs): " << elapsed.count() << "\n";
}

