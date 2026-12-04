#include "grayscale.hpp"
#include <iostream>

void grayRow(const cv::Vec3b* src, uchar* dst, int cols) {
        for (int col = 0; col < cols; col++) {
                uchar b = src[col][0], g = src[col][1], r = src[col][2];
                int sum = 54 * r + 183 * g + 18 * b + 128;
                dst[col] = static_cast<uchar>(sum >> 8);
        }
}

void convertToGrayscale(const cv::Mat& colorImage, cv::Mat& gray) {
    CV_Assert(colorImage.type() == CV_8UC3);
    for (int row = 0; row < colorImage.rows; row++) {
        grayRow(colorImage.ptr<cv::Vec3b>(row), gray.ptr<uchar>(row), colorImage.cols);
    }
}

