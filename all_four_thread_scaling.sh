for imp in sobel_optimized sobel_pool sobel_tiles sobel_combined;
do for t in 1 2 4 8;
do ./$imp --iterations 100 --threads $t --input ~/Desktop/FinalProject/frame4k.png; done; done
