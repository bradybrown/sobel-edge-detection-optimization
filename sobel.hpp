#ifndef SOBEL_HPP
#define SOBEL_HPP

#include <opencv2/opencv.hpp>
#include <vector>

void sobelAt(const cv::Mat& grayFrame, cv::Mat& output);
void sobelRow(const uchar* rows[3], uchar* outRow, int outCols);
void sobelPtr(const cv::Mat& grayFrame, cv::Mat& output);
void sobelStreaming(const cv::Mat& colorImage, cv::Mat& output, std::vector<uchar>& lineBuf);

#endif

