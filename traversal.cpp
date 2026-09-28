#include <array>
#include <chrono>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <memory>
#include <string>

template <std::size_t ROWS, std::size_t COLS>
std::uint64_t rowMajor(
    const std::unique_ptr<std::array<std::uint32_t, COLS>[]>& matrix)
{
    std::uint64_t checksum = 0;

    for (std::size_t row = 0; row < ROWS; row++)
    {
        for (std::size_t col = 0; col < COLS; col++)
        {
            checksum += matrix[row][col];
        }
    }

    return checksum;
}

template <std::size_t ROWS, std::size_t COLS>
std::uint64_t columnMajor(
    const std::unique_ptr<std::array<std::uint32_t, COLS>[]>& matrix)
{
    std::uint64_t checksum = 0;

    for (std::size_t col = 0; col < COLS; col++)
    {
        for (std::size_t row = 0; row < ROWS; row++)
        {
            checksum += matrix[row][col];
        }
    }

    return checksum;
}

template <std::size_t ROWS, std::size_t COLS>
void runExperiment(const std::string& name, std::size_t repetitions)
{
    using Row = std::array<std::uint32_t, COLS>;

    // Dynamically allocate an array of rows
    auto matrix = std::make_unique<Row[]>(ROWS);

    // Initialize the entire array before timing
    for (std::size_t row = 0; row < ROWS; row++)
    {
        for (std::size_t col = 0; col < COLS; col++)
        {
            matrix[row][col] =
                static_cast<std::uint32_t>((row + col) % 256);
        }
    }

    std::uint64_t rowChecksum = 0;
    std::uint64_t columnChecksum = 0;

    // Time repeated row-major traversals
    auto rowStart = std::chrono::steady_clock::now();

    for (std::size_t trial = 0; trial < repetitions; trial++)
    {
        rowChecksum += rowMajor<ROWS, COLS>(matrix);
    }

    auto rowEnd = std::chrono::steady_clock::now();

    // Time repeated column-major traversals
    auto columnStart = std::chrono::steady_clock::now();

    for (std::size_t trial = 0; trial < repetitions; trial++)
    {
        columnChecksum += columnMajor<ROWS, COLS>(matrix);
    }

    auto columnEnd = std::chrono::steady_clock::now();

    const std::size_t elements = ROWS * COLS;
    const std::size_t totalBytes =
        elements * sizeof(std::uint32_t);

    // Average time for one complete traversal
    double rowSeconds =
        std::chrono::duration<double>(rowEnd - rowStart).count()
        / repetitions;

    double columnSeconds =
        std::chrono::duration<double>(columnEnd - columnStart).count()
        / repetitions;

    double rowNanosecondsPerElement =
        rowSeconds * 1'000'000'000.0 / elements;

    double columnNanosecondsPerElement =
        columnSeconds * 1'000'000'000.0 / elements;

    // A value above 1 means row-major was faster
    double rowSpeedup = columnSeconds / rowSeconds;

    std::cout << "\n--- " << name << " array ---\n";
    std::cout << "Dimensions:             "
              << ROWS << " x " << COLS << '\n';
    std::cout << "Elements:               "
              << elements << '\n';
    std::cout << "Total size:             "
              << totalBytes << " bytes ("
              << totalBytes / 1024.0 << " KiB)\n";
    std::cout << "Repetitions:            "
              << repetitions << '\n';

    std::cout << std::fixed << std::setprecision(6);

    std::cout << "Row-major time:         "
              << rowSeconds * 1000.0 << " ms\n";
    std::cout << "Column-major time:      "
              << columnSeconds * 1000.0 << " ms\n";

    std::cout << "Row time per element:   "
              << rowNanosecondsPerElement << " ns\n";
    std::cout << "Column time per element:"
              << columnNanosecondsPerElement << " ns\n";

    if (rowSpeedup >= 1.0)
    {
        std::cout << "Row-major speedup:      "
                  << rowSpeedup << "x\n";
    }
    else
    {
        std::cout << "Row-major slowdown:     "
                  << rowSeconds / columnSeconds << "x\n";
    }

    std::cout << "Row checksum:           "
              << rowChecksum << '\n';
    std::cout << "Column checksum:        "
              << columnChecksum << '\n';
    std::cout << "Checksums match:        "
              << (rowChecksum == columnChecksum ? "Yes" : "No")
              << '\n';
}

int main()
{
    // About 400 bytes: tens to hundreds of elements
    runExperiment<10, 10>("Small", 1'000'000);

    // About 40 KiB: thousands of elements
    runExperiment<100, 100>("Medium", 10'000);

    // About 16 MiB: more than 100,000 elements
    runExperiment<2048, 2048>("Large", 20);

    return 0;
}
