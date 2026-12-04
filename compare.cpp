// pixel by pixel comparison of two sobel output images
#include <opencv2/opencv.hpp>
#include <iostream>

int main(int argc, char** argv) {
	if (argc != 3) { std::cerr << "Usage: compare ref.png test.png\n"; return 2; }
	cv::Mat ref = cv::imread(argv[1], cv::IMREAD_GRAYSCALE);
	cv::Mat test = cv::imread(argv[2], cv::IMREAD_GRAYSCALE);
	if (ref.empty() || test.empty() || ref.size() != test.size()) {
		std::cout << "FAIL: count not read images or sizes differ\n";
		return 1;
	}

	cv::Mat diff;
	cv::absdiff(ref, test, diff);
	double maxDiff = 0;
	cv::minMaxLoc(diff, nullptr, &maxDiff); // largest difference
	int diffPixels =  cv::countNonZero(diff); // how many pixels differ at all
	std::cout << argv[2] << "  max_diff =" << maxDiff << "  diff_pixels=" << diffPixels << "  " << (diffPixels == 0 ? "PASS" : "FAIL") << "\n";
	return diffPixels == 0 ? 0 : 1;
}
