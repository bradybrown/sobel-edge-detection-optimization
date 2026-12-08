#ifndef PARALLEL_TILES_HPP
#define PARALLEL_TILES_HPP

#include <opencv2/opencv.hpp>
#include <vector>

// Computes first Sobel output row opened by thread t (out of n threads)
// Thread t owns [stripBegin(t), stripBegin(t+1)]
inline int stripBegin(int t, int n, int outRows) {
	return (int)(long long)t * outRows / n;
}

void allocStrips_tiles(std::vector<cv::Mat>& strips, int nThreads, int rows, int cols);
void pipelineParallel_tiles(const cv::Mat&color, cv::Mat& out, int nThreads, std::vector<cv::Mat>& strips);

#endif
