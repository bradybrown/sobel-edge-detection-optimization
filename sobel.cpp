#include "sobel.hpp"
#include "grayscale.hpp"
#include <cmath>
#include <algorithm>

static const int gx[3][3] = {{-1, 0, 1}, {-2, 0, 2}, {-1, 0, 1}};
static const int gy[3][3] = {{-1, -2, -1}, {0, 0, 0}, {1, 2, 1}};

// Baseline: full grayscale frame, cv::Mat::at() for every pixel access
void sobelAt(const cv::Mat& grayFrame, cv::Mat& output) {
        CV_Assert(grayFrame.type() == CV_8UC1); // make sure the image is grayscale

        int outRows = grayFrame.rows - 2;
        int outCols = grayFrame.cols - 2; // 2 rows and 2 cols smaller because border pixels don't have a 3x3 neighborhood

        for (int row = 0; row < outRows; row++) {
                for (int col = 0; col < outCols; col++) {
                        int sumX = 0; int sumY = 0;

                        for (int ky = 0; ky < 3; ky++) {
                                for (int kx = 0; kx < 3; kx++) {
                                        uchar pixel = grayFrame.at<uchar>(row + ky, col + kx);
                                        sumX += gx[ky][kx] * pixel;
                                        sumY += gy[ky][kx] * pixel;
                                }
                        }

                        int magnitude = std::abs(sumX) + std::abs(sumY);
                        int clamped = std::clamp(magnitude, 0, 255);

                        output.at<uchar>(row, col) = static_cast<uchar>(clamped);
                }
        }
}

// One output row from three input rows (shared by ptr + streaming versions)
void sobelRow(const uchar* rows[3], uchar* outRow, int outCols) {
        const uchar* local[3] = { rows[0], rows[1], rows[2] }; // local copy so that stores to outRow can't alias them
        for (int col = 0; col < outCols; col++) {
                int sumX = 0; int sumY = 0;

                for (int ky = 0; ky < 3; ky++) {
                        for (int kx = 0; kx < 3; kx++) {
                                uchar pixel = local[ky][col + kx];
                                sumX += gx[ky][kx] * pixel;
                                sumY += gy[ky][kx] * pixel;
                        }
                }

                int magnitude = std::abs(sumX) + std::abs(sumY);
                int clamped = std::clamp(magnitude, 0, 255);

                outRow[col] = static_cast<uchar>(clamped);
        }
}

// Full grayscale frame, row-pointer access
void sobelPtr(const cv::Mat& grayFrame, cv::Mat& output) {
        CV_Assert(grayFrame.type() == CV_8UC1);

        for (int row = 0; row < output.rows; row++) {
                const uchar* rows[3] = { grayFrame.ptr<uchar>(row), grayFrame.ptr<uchar>(row + 1), grayFrame.ptr<uchar>(row + 2) };
                sobelRow(rows, output.ptr<uchar>(row), output.cols);
        }
}

// Streaming: color rows -> three rotating grayscale row buffers -> Sobel output row
void sobelStreaming(const cv::Mat& colorImage, cv::Mat& output, std::vector<uchar>& lineBuf) {
        CV_Assert(colorImage.type() == CV_8UC3);

        int cols = colorImage.cols;
        uchar* line[3] = { lineBuf.data(), lineBuf.data() + cols, lineBuf.data() + 2 * cols };

        // prime the first two grayscale rows
        grayRow(colorImage.ptr<cv::Vec3b>(0), line[0], cols);
        grayRow(colorImage.ptr<cv::Vec3b>(1), line[1], cols);

        for (int row = 0; row < output.rows; row++) {
                grayRow(colorImage.ptr<cv::Vec3b>(row + 2), line[2], cols); // produce the bottom row

                const uchar* rows[3] = { line[0], line[1], line[2] };
                sobelRow(rows, output.ptr<uchar>(row), output.cols);

                // rotate pointers: oldest row becomes the next one to overwrite
                uchar* oldest = line[0];
                line[0] = line[1];
                line[1] = line[2];
                line[2] = oldest;
        }
}

