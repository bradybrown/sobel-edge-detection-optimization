#ifndef PARALLEL_TILES_HPP
#define PARALLEL_TILES_HPP

#include <opencv2/opencv.hpp>
#include <vector>
#include "parallel.hpp"

void allocStrips_tiles(std::vector<cv::Mat>& strips, int nThreads, int rows, int cols);
void pipelineParallel_tiles(const cv::Mat&color, cv::Mat& out, int nThreads, std::vector<cv::Mat>& strips);
void worker_tiles(const cv::Mat& color, cv::Mat& out, cv::Mat& strip, int r0, int r1);

#endif
