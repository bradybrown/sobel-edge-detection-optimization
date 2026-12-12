// Lab 7 benchmark: one frame and N iterations of grayscale and sobel
#include <opencv2/opencv.hpp>
#include <iostream>
#include <string>
#include <vector>
#include <cstdlib>
#include <cstdint>
#include <stdexcept>
#include <chrono>

#include "grayscale.hpp"
#include "sobel.hpp"
#include "parallel.hpp"
#include "parallel_tiles.hpp"
#include "pool.hpp"

#if defined(IMPL_ORIGINAL)
const char* CONFIG = "original";
#elif defined(IMPL_POOL)
const char* CONFIG = "pool";
#elif defined(IMPL_TILES)
const char* CONFIG = "tiles";
#elif defined(IMPL_COMBINED)
const char* CONFIG = "combined";
#else
const char* CONFIG = "optimized";
#endif

std::uint64_t checksum(const cv::Mat& image) {
	if (image.type() != CV_8UC1) {
		throw std::invalid_argument("checksum expects a CV_8UC1 image");
	}

	std::uint64_t hash = 14695981039346656037ULL;
	constexpr std::uint64_t prime = 1099511628211ULL;

	for (int y = 0; y < image.rows; ++y) {
		const std::uint8_t* row = image.ptr<std::uint8_t>(y);
		for (int x = 0; x < image.cols; ++x) {
			hash ^= row[x];
			hash *= prime;
		}
	}

	return hash;
}

int main(int argc, char** argv) {
	// parse args
	std::string input = "frame.png";
	std::string dumpPath = "";
	int iterations = 0;
	int threads = 1;
	std::string video = "";
	double seconds = 300;
	bool display = false;

	for (int i = 1; i < argc; i++) {
		std::string a = argv[i];
		if (a == "--input" && i + 1 < argc) input = argv[++i];
		else if (a == "--iterations" && i + 1 < argc) iterations = std::atoi(argv[++i]);
		else if (a == "--threads" && i + 1 < argc) threads = std::atoi(argv[++i]);
		else if (a == "--dump" && i + 1 < argc) dumpPath = argv[++i];
		else if (a == "--video" && i + 1 < argc) video = argv[++i];
		else if (a == "--seconds" && i + 1 < argc) seconds = std::atof(argv[++i]);
		else if (a == "--display") display = true;
		else {
			std::cerr << "Usage: " << argv[0] << " (--iterations N [--input frame.png] | --video file.mp4 [--seconds S] [--display]) [--threads T] [--dump out.png]\n";
			return 2;
		}
	}

	if ((video.empty() && iterations < 1) || threads < 1) {
		std::cerr << "iterations and threads must be >= 1\n";
		return 2;
	}
#ifdef IMPL_ORIGINAL
	if (threads != 1) { std::cerr << "original is single-threaded\n"; return 2; }
#endif

	// keep opencv from starting its own background worker threads
	cv::setNumThreads(0);
	
	// setup: outside the measured loop
	cv::Mat color;
	cv::VideoCapture cap;
	if (!video.empty()) {
		cap.open(video);
		if (!cap.isOpened() || !cap.read(color)) {
			std::cerr << "Could not read video " << video << "\n";
			return 1;
		}
	} else {
		color = cv::imread(input, cv::IMREAD_COLOR);
	}
	if (color.empty()) { std::cerr << "Could not read " << input << "\n"; return 1; }

	cv::Mat out(color.rows - 2, color.cols - 2, CV_8UC1, cv::Scalar(0));
#ifdef IMPL_ORIGINAL
	cv::Mat gray(color.rows, color.cols, CV_8UC1);
#elif defined(IMPL_POOL)
	WorkerPool pool(threads, color.rows, color.cols, worker, allocStrips); // threads created once here (outside of any timing)
#elif defined(IMPL_TILES)
	std::vector<cv::Mat> strips;
	allocStrips_tiles(strips, threads, color.rows, color.cols);
#elif defined(IMPL_COMBINED)
	WorkerPool pool(threads, color.rows, color.cols, worker_tiles, allocStrips_tiles);
#else
	std::vector<cv::Mat> strips;
	allocStrips(strips, threads, color.rows, color.cols);
#endif

	// one frame of grayscale + sobel for the selected implementation
	auto process = [&]() {
#ifdef IMPL_ORIGINAL
		convertToGrayscale(color, gray); // full grayscale frame
		sobelAt(gray, out); // .at() sobel on the full frame
#elif defined(IMPL_POOL) || defined(IMPL_COMBINED)
		pool.run(color, out);
#elif defined(IMPL_TILES)
		pipelineParallel(color, out, threads, strips, worker_tiles);
#else
		pipelineParallel(color, out, threads, strips, worker); // fused strips and N threads
#endif
	};

	// video mode: decode -> process -> (optional) display every frame; end_to_end_fps covers all of it, proc_* covers only grayscale+sobel; stop after --seconds or end of video
	if (!video.empty()) {
		double procMs = 0, dispMs = 0;
		long frames = 0;
		const char* win = "Sobel output";
		if (display) cv::namedWindow(win, cv::WINDOW_NORMAL);
		auto start = std::chrono::steady_clock::now();
		do {
			auto a = std::chrono::steady_clock::now();
			process();
			auto b = std::chrono::steady_clock::now();
			procMs += std::chrono::duration<double, std::milli>(b - a).count();
			frames++;
			if (display) {
				cv::imshow(win, out);
				int key = cv::waitKey(1); // lets the window redraw; ESC stops early
				dispMs += std::chrono::duration<double, std::milli>(std::chrono::steady_clock::now() - b).count();
				if (key == 27) break;
			}
			if (std::chrono::duration<double>(b - start).count() >= seconds) break;
		} while (cap.read(color));
		double wallS = std::chrono::duration<double>(std::chrono::steady_clock::now() - start).count();

		std::cout << "version=" << CONFIG
			  << " threads=" << threads
			  << " mode=video"
			  << " display=" << (display ? 1 : 0)
			  << " frames=" << frames
			  << " wall_s=" << wallS
			  << " end_to_end_fps=" << frames / wallS
			  << " proc_ms_per_frame=" << procMs / frames
			  << " proc_fps=" << 1000.0 * frames / procMs
			  << " display_ms_per_frame=" << dispMs / frames
			  << " last_frame_checksum=" << checksum(out) << "\n";

		if (!dumpPath.empty()) cv::imwrite(dumpPath, out);
		return 0;
	}

	// benchmark mode: same frame, repeated processing loop, kernel work only
	auto t0 = std::chrono::steady_clock::now();
	for (int it = 0; it < iterations; it++) process();
	auto t1 = std::chrono::steady_clock::now();
	double msPerFrame = std::chrono::duration<double, std::milli>(t1 - t0).count() / iterations;

	// after the loop print out the results
	std::uint64_t hash = checksum(out);
	std::cout << "version=" << CONFIG
		  << " threads=" << threads
		  << " iterations=" << iterations
		  << " checksum=" << hash
		  << " ms_per_frame=" << msPerFrame << "\n";

	if (!dumpPath.empty()) cv::imwrite(dumpPath, out);
	return 0;
}
