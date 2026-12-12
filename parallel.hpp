#ifndef PARALLEL_HPP
#define PARALLEL_HPP

#include <opencv2/opencv.hpp>
#include <vector>

using Kernel = void(*)(const cv::Mat& color, cv::Mat& out, cv::Mat& scratch, int r0, int r1);
using AllocFn = void(*)(std::vector<cv::Mat>& strips, int nThreads, int rows, int cols); 

// Computes first Sobel output row opened by thread t (out of n threads)
// Thread t owns output rows [stripBegin(t), stripBegin(t+1))  (end exclusive)
inline int stripBegin(int t, int n, int outRows) {
	return (int)(long long)t * outRows / n;
}

void worker(const cv::Mat& color, cv::Mat& out, cv::Mat& strip, int r0, int r1);
void allocStrips(std::vector<cv::Mat>& strips, int nThreads, int rows, int cols);
void pipelineParallel(const cv::Mat&color, cv::Mat& out, int nThreads, std::vector<cv::Mat>& strips, Kernel kernel);

#endif
