// Lab 7 benchmark: one frame and N iterations of grayscale and sobel
#include <opencv2/opencv.hpp>
#include <iostream>
#include <string>
#include <vector>
#include <cstdlib>

#include "grayscale.hpp"
#include "sobel.hpp"
#include "parallel.hpp"

#ifdef IMPL_ORIGINAL
const char* CONFIG = "original";
#else
const char* CONFIG = "optimized";
#endif

int main(int argc, char** argv) {
	// parse args
	std::string input = "frame.png";
	std::string dumpPath = "";
	int iterations = 0;
	int threads = 1;

	for (int i = 1; i < argc; i++) {
		std::string a = argv[i];
		if (a == "--input" && i + 1 < argc) input = argv[++i];
		else if (a == "--iterations" && i + 1 < argc) iterations = std::atoi(argv[++i]);
		else if (a == "--threads" && i + 1 < argc) threads = std::atoi(argv[++i]);
		else if (a == "--dump" && i + 1 < argc) dumpPath = argv[++i];
		else {
			std::cerr << "Usage: " << argv[0] << " --iterations N [--threads T] [--input frame.png] [--dump out.png]\n";
			return 2;
		}
	}
	if (iterations < 1 || threads < 1) {
		std::cerr << "iterations and threads must be >= 1\n";
		return 2;
	}
#ifdef IMPL_ORIGINAL
	if (threads != 1) { std::cerr << "original is single-threaded\n"; return 2; }
#endif

	// keep opencv from starting its own background worker threads
	cv::setNumThreads(0);
	
	// setup: outside the measured loop
	cv::Mat color = cv::imread(input, cv::IMREAD_COLOR);
	if (color.empty()) { std::cerr << "Could not read " << input << "\n"; return 1; }

	cv::Mat out(color.rows - 2, color.cols - 2, CV_8UC1, cv::Scalar(0));
#ifdef IMPL_ORIGINAL
	cv::Mat gray(color.rows, color.cols, CV_8UC1);
#else
	std::vector<cv::Mat> strips;
	allocStrips(strips, threads, color.rows, color.cols);
#endif

	// repeated processing loop, kernel work only
	for (int it = 0; it < iterations; it++) {
#ifdef IMPL_ORIGINAL
		convertToGrayscale(color, gray); // full grayscale frame
		sobelAt(gray, out); // .at() sobel on the full frame
#else
		pipelineParallel(color, out, threads, strips); // fused strips and N threads
#endif
	}

	// after the loop print out the results
	double checksum = cv::sum(out)[0];
	std::cout << std::fixed;
	std::cout.precision(0);
	std::cout << "config=" << CONFIG
		  << " threads=" << threads
		  << " iterations=" << iterations
		  << " checksum=" << checksum << "\n";

	if (!dumpPath.empty()) cv::imwrite(dumpPath, out);
	return 0;
}
