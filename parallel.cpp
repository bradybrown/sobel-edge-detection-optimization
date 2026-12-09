#include "parallel.hpp"
#include "grayscale.hpp"
#include "sobel.hpp"
#include <thread>
#include <functional>

// Job of one thread - grayscale its strip and put into private buffer then sobel output rows
void worker(const cv::Mat& color, cv::Mat& out, cv::Mat& strip, int r0, int r1) {
        if (r0 >= r1) return;
        int cols = color.cols;

        // Output row r needs gray rows r, r + 1, r + 2 (out row centered on grayscale row r +1 )
        int nGray = (r1 - r0) + 2;
        for (int i = 0; i < nGray; i++)
                grayRow(color.ptr<cv::Vec3b>(r0 + i), strip.ptr<uchar>(i), cols);

        // Run sobel - output row uses strip rows (r-r0), +1, +2
        for (int r = r0; r < r1; r++) {
                int s = r - r0;
                const uchar* rows[3] = { strip.ptr<uchar>(s), strip.ptr<uchar>(s+1), strip.ptr<uchar>(s + 2) };
                sobelRow(rows, out.ptr<uchar>(r), out.cols);
        }
}

// rows / cols = full color frame size, output has rows-2 rows
void allocStrips(std::vector<cv::Mat>&strips, int nThreads, int rows, int cols) {
        int outRows = rows - 2;
        strips.resize(nThreads);
        for (int t = 0; t < nThreads; t++) {
                int h = stripBegin(t + 1, nThreads, outRows) - stripBegin(t, nThreads, outRows);
                strips[t].create(h + 2, cols, CV_8UC1);
        }
}

void pipelineParallel(const cv::Mat& color, cv::Mat& out, int nThreads, std::vector<cv::Mat>& strips, Kernel kernel) {
        CV_Assert(color.type() == CV_8UC3 && (int)strips.size() == nThreads);
        int outRows = out.rows;
        std::vector<std::thread> pool;
        pool.reserve(nThreads - 1);
        for (int t = 0; t < nThreads - 1; t++)
                pool.emplace_back(kernel, std::cref(color), std::ref(out), std::ref(strips[t]), stripBegin(t, nThreads, outRows), stripBegin(t + 1, nThreads, outRows));

        // main thread does last strip itself instead of sitting idle waiting
        int last = nThreads - 1;
        kernel(color, out, strips[last], stripBegin(last, nThreads, outRows), outRows);

        for (auto& th : pool) th.join();
}

