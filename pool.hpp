#ifndef POOL_HPP
#define POOL_HPP

#include <opencv2/opencv.hpp>
#include <vector>
#include <thread>
#include <mutex>
#include <condition_variable>
#include "parallel.hpp"

// Persistent worker pool: threads are created once and then reused for every frame
class WorkerPool {
public:
	WorkerPool(int nThreads, int rows, int cols, Kernel kernel, AllocFn alloc);
	~WorkerPool();
	void run(const cv::Mat& color, cv::Mat& out); // process 1 frame
	WorkerPool(const WorkerPool&) = delete; // owns threads so there's no copying
	WorkerPool& operator=(const WorkerPool&) = delete;
private:
	Kernel kernel;
	void loop(int t); // what each helper thread will run forever
	int nThreads;
	std::vector<cv::Mat> strips;
	std::vector<std::thread> threads;
	std::mutex m;
	std::condition_variable startCv; // main to workers (there is a new frame ready)
	std::condition_variable doneCv; // workers to main (all threads finished frame)
	unsigned long generation = 0; // frame counter
	int remaining = 0; // # of helper threads not yet done with current frame
	bool stop = false; // set by destructor to shut down pool
	const cv::Mat* color = nullptr; // current frame input
	cv::Mat* out = nullptr; // current frame output	
};

#endif
