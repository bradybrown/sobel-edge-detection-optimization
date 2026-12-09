for imp in sobel_optimized sobel_tiles;
do for t in 1 2 4 8;
do ./$imp --iterations 500 --threads $t --input ~/Desktop/FinalProject/frame4k.png; done; done
