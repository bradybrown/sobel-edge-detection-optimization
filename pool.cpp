#include "pool.hpp"
#include "parallel.hpp"

WorkerPool::WorkerPool(int n, int rows, int cols, Kernel k, AllocFn alloc) : kernel(k), nThreads(n) {
	alloc(strips, n, rows, cols);
	threads.reserve(n - 1);
	for (int t = 0; t < n - 1; t++) // main thread is worker n-1
		threads.emplace_back(&WorkerPool::loop, this, t);
}

WorkerPool::~WorkerPool() {
	{
		std::lock_guard<std::mutex> lk(m);
		stop = true;
	}
	startCv.notify_all();
	for (auto& th : threads) th.join();
}

void WorkerPool::loop(int t) {
	unsigned long seen = 0;
	for (;;) {
		const cv::Mat* c;
		cv::Mat* o;
		{
			std::unique_lock<std::mutex> lk(m);
			startCv.wait(lk, [&] { return stop || generation != seen; });
			if (stop) return;
			seen = generation;
			c = color;
			o = out;
		} // lock is released here so all worker threads compute in parallel

		int outRows = o->rows;
		kernel(*c, *o, strips[t], stripBegin(t, nThreads, outRows), stripBegin(t + 1, nThreads, outRows));

		std::lock_guard<std::mutex> lk(m);
		if (--remaining == 0) doneCv.notify_one();
	}
}

void WorkerPool::run(const cv::Mat& c, cv::Mat& o) {
	{
		std::lock_guard<std::mutex> lk(m);
		color = &c;
		out = &o;
		remaining = nThreads - 1;
		generation++;
	}
	startCv.notify_all();

	// main thread does last band itself (same as baseline thread handling logic)
	int last = nThreads - 1;
	kernel(c, o, strips[last], stripBegin(last, nThreads, o.rows), o.rows);

	std::unique_lock<std::mutex> lk(m);
	doneCv.wait(lk, [&] { return remaining == 0; });
}
