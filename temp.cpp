#include "parallel.hpp"
#include "grayscale.hpp"
#include "sobel.hpp"
#include <thread>
#include <functional>
#include <algorithm>

// 1 = full-width streaming, 2 = half-width tiled streaming.
// Rebuild after changing this value.
static constexpr int TILES_PER_BAND = 2;

static_assert(TILES_PER_BAND == 1 || TILES_PER_BAND == 2,
              "Choose one or two tiles per band.");

// Job of one thread - stream each tile through a private three-row
// grayscale buffer, then write its sobel output rows
static void worker(const cv::Mat& color, cv::Mat& out, cv::Mat& strip, int r0, int r1) {
    if (r0 >= r1) return;

    // Divide the OUTPUT width. Round up to handle odd widths.
    int tileOutputCols =
        (out.cols + TILES_PER_BAND - 1) / TILES_PER_BAND;

    // Process each tile down the entire band before moving right.
    for (int c0 = 0; c0 < out.cols; c0 += tileOutputCols) {
        int c1 = std::min(c0 + tileOutputCols, out.cols);
        int outputCols = c1 - c0;
        int inputCols = outputCols + 2;

        // Reuse the same three grayscale rows for each tile.
        uchar* line[3] = {
            strip.ptr<uchar>(0),
            strip.ptr<uchar>(1),
            strip.ptr<uchar>(2)
        };
`
        // Convert the first two required rows for this band and tile.
        // c0 offsets the source pointer by whole BGR pixels.
        grayRow(color.ptr<cv::Vec3b>(r0) + c0, line[0], inputCols);

        grayRow(color.ptr<cv::Vec3b>(r0 + 1) + c0, line[1], inputCols);

        // Output row r needs gray rows r, r + 1, r + 2
        // (out row centered on grayscale row r + 1)
        for (int r = r0; r < r1; r++) {
            // Produce the next required grayscale row.
            grayRow(color.ptr<cv::Vec3b>(r + 2) + c0,
                    line[2], inputCols);

            // Run sobel - the rotating buffers contain rows r, r+1, r+2.
            const uchar* rows[3] = {
                line[0], line[1], line[2]
            };

            // Offset the output pointer to this tile's starting column.
            sobelRow(rows, out.ptr<uchar>(r) + c0, outputCols);

            // Rotate pointers: oldest row becomes the next to overwrite.
            uchar* oldest = line[0];
            line[0] = line[1];
            line[1] = line[2];
            line[2] = oldest;
        }
    }
}

// rows / cols = full color frame size, output has rows-2 rows
void allocStrips(std::vector<cv::Mat>& strips, int nThreads, int rows, int cols) {
    CV_Assert(nThreads >= 1 && rows >= 3 && cols >= 3);

    int outCols = cols - 2;
    int tileOutputCols = (outCols + TILES_PER_BAND - 1) / TILES_PER_BAND;
    strips.resize(nThreads);

    for (int t = 0; t < nThreads; t++) {
        // Three grayscale rows, including the tile's halo columns.
        // Allocate for the largest tile; both tiles reuse this buffer.
        strips[t].create(3, tileOutputCols + 2, CV_8UC1);
    }
}

void pipelineParallel(const cv::Mat& color, cv::Mat& out, int nThreads, std::vector<cv::Mat>& strips) {
    CV_Assert(nThreads >= 1 && color.type() == CV_8UC3 && (int)strips.size() == nThreads);
    int outRows = out.rows;
    std::vector<std::thread> pool;
    pool.reserve(nThreads - 1);
    for (int t = 0; t < nThreads - 1; t++)
        pool.emplace_back(worker, std::cref(color), std::ref(out), std::ref(strips[t]), stripBegin(t, nThreads, outRows), stripBegin(t + 1, nThreads, outRows));

    // main thread does last strip itself instead of sitting idle waiting
    int last = nThreads - 1;
    worker(color, out, strips[last], stripBegin(last, nThreads, outRows), outRows);

    for (auto& th : pool) th.join();
}
