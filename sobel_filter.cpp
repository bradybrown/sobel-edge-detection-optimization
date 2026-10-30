/************************************************************************
 * File: sobel_filter.cpp
 * 
 * Description: This will store the functions:
 *              - applySobel(): That applies the sobel filter to an image
 *              - makeGrayscale(): Converts RGB image into a grayscale image 
 *                         based on the ITU-R recommended algorithm
 * Author: Brady Brown & Aram Sodhi
 * 
 * Revisions: 
 *      - First version | 9/10/26: Implemented grayscale with the floating
 *                         floating point values of the ITU-R. Implemented 
 *                         sobel filter with a gradient magnitude 
 *                         calculated with sqrt(Gx^2 + Gy^2)
 *      
*************************************************************************/

#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>

#include "sobel_filter.hpp"




// Lab 4: Historical return descriptions now refer to the caller-owned output.
/* 
    Applies the sobel filter.
    
    Returns an image that is (W-2) * (H-2). Smaller than the original resolution. 
*/
// Lab 4, Part 1: Caller supplies the reusable output buffer.
void applySobel(const cv::Mat &frame, cv::Mat &sobelFrame) {
    CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale

    // TODO: Could put these in the for loop instead of creating new vars
    int newRows = frame.rows - 2;
    int newCols = frame.cols - 2;

    CV_Assert(newRows > 0 && newCols > 0);
    CV_Assert(sobelFrame.type() == CV_8UC1 &&
              sobelFrame.rows == newRows && sobelFrame.cols == newCols);

    // Operate on (almost) every pixel: output resolution = (w-2)(h-2)
    for (int y = 0; y < newRows; y++) {
        for (int x = 0; x < newCols; x++) {
            int sumX = 0; 
            int sumY = 0;
            
            for (int dy = 0; dy < 3; dy++) {
                for(int dx = 0; dx < 3; dx++) {
                    // For each pixel in the 3x3 neighborhood, apply the filter
                    uchar pixel = frame.at<uchar>(y + dy, x + dx);
                    sumX += pixel * sobel_Gx[dy][dx];
                    sumY += pixel * sobel_Gy[dy][dx];
                }
            }

            int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
            int clamped = std::clamp(gradient_magnitude, 0, 255);
            
            sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
        }
    } 

    // Output has been written into the caller-owned reusable buffer.

}

// Part 3: Using ptrs instead of .at
void applySobelPtr(const cv::Mat &frame, cv::Mat &sobelFrame) {
    CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale

    // TODO: Could put these in the for loop instead of creating new vars
    int newRows = frame.rows - 2;
    int newCols = frame.cols - 2;

    CV_Assert(newRows > 0 && newCols > 0);
    CV_Assert(sobelFrame.type() == CV_8UC1 &&
              sobelFrame.rows == newRows && sobelFrame.cols == newCols);

    // Operate on (almost) every pixel: output resolution = (w-2)(h-2)
    for (int y = 0; y < newRows; y++) {
        uchar *outputPtr = sobelFrame.ptr<uchar>(y);
        // Lab 4, Part 3: Obtain each neighborhood row once per output row.
        // ptr() respects the input Mat's stride, including padded/ROI images.
        const uchar *inputRows[3] = {
            frame.ptr<uchar>(y),
            frame.ptr<uchar>(y + 1),
            frame.ptr<uchar>(y + 2)
        };

        for (int x = 0; x < newCols; x++) {
            int sumX = 0; 
            int sumY = 0;
            
            for (int dy = 0; dy < 3; dy++) {
                
                const uchar *inputPtr = inputRows[dy];
                
                for(int dx = 0; dx < 3; dx++) {
                    // For each pixel in the 3x3 neighborhood, apply the filter
                    uchar pixel = inputPtr[x + dx];

                    sumX += pixel * sobel_Gx[dy][dx];
                    sumY += pixel * sobel_Gy[dy][dx];
                }
            }

            int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
            int clamped = std::clamp(gradient_magnitude, 0, 255);
            
            outputPtr[x] = static_cast<uchar>(clamped);
        }
    } 

    // Output has been written into the caller-owned reusable buffer.

}

/* 
    Converts the colored frame into a grayscale one with the BGR values having 
    a varied impact on the translated gray pixel. 
    
    Returns a 1 channel cv::Mat object 
*/
// Lab 4, Part 1: Original fixed-point arithmetic, with reusable storage.
void makeGrayscale(const cv::Mat &coloredFrame, cv::Mat &grayFrame) {
    CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR

    CV_Assert(grayFrame.type() == CV_8UC1 &&
              grayFrame.size() == coloredFrame.size());

     for (int y = 0; y < coloredFrame.rows; y++) {
        for (int x = 0; x < coloredFrame.cols; x++) {
            cv::Vec3b pixel = coloredFrame.at<cv::Vec3b>(y, x);
            uchar blue = pixel[0];
            uchar green = pixel[1];
            uchar red = pixel[2];

            uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
            
            // Divide intermed value by 256 by shifting. Now it can fit into into a byte
            grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
        }
    }
    
     
    // Output has been written into the caller-owned reusable buffer.
}

// Part 3: Using ptrs instead of .at
void makeGrayscalePtr(const cv::Mat &coloredFrame, cv::Mat &grayFrame) {
    CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR

    CV_Assert(grayFrame.type() == CV_8UC1 &&
              grayFrame.size() == coloredFrame.size());

     for (int y = 0; y < coloredFrame.rows; y++) {
        const cv::Vec3b *color_row_ptr = coloredFrame.ptr<cv::Vec3b>(y);

        uchar *gray_row_ptr = grayFrame.ptr<uchar>(y);
        
        for (int x = 0; x < coloredFrame.cols; x++) {
            cv::Vec3b pixel = color_row_ptr[x];
            uchar blue = pixel[0];
            uchar green = pixel[1];
            uchar red = pixel[2];

            uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
            
            // Divide intermed value by 256 by shifting. Now it can fit into into a byte
            gray_row_ptr[x] = static_cast<uchar>(intermediate_gray_pixel >> 8);
        }
    }
    
     
    // Output has been written into the caller-owned reusable buffer.
}



// Lab 4, Part 5: Ordinary helper function, not a lambda.
// Convert one color row into one of the three grayscale buffers
static void convertRowToGray(const cv::Mat& coloredFrame, cv::Mat& grayRows,
                             int colorRow, int bufferRow)
{
    const cv::Vec3b* row_ptr =
        coloredFrame.ptr<cv::Vec3b>(colorRow);

    uchar* grayFrame =
        grayRows.ptr<uchar>(bufferRow);

    for (int x = 0; x < coloredFrame.cols; x++)
    {
        cv::Vec3b pixel = row_ptr[x];

        uchar blue = pixel[0];
        uchar green = pixel[1];
        uchar red = pixel[2];

        uint16_t intermediate_gray_pixel =
            grayscale_R * red +
            grayscale_G * green +
            grayscale_B * blue;

        // Divide by 256 using a right shift
        grayFrame[x] =
            static_cast<uchar>(
                intermediate_gray_pixel >> 8
            );
    }
}


// Part 5 Streaming 3 rows at a time to convert colored to sobel on loop 
void streamColorToSobel(const cv::Mat& coloredFrame,
                        cv::Mat& sobelFrame, cv::Mat& grayRows)
{
    CV_Assert(coloredFrame.type() == CV_8UC3);
    CV_Assert(coloredFrame.rows >= 3);
    CV_Assert(coloredFrame.cols >= 3);

    int newRows = coloredFrame.rows - 2;
    int newCols = coloredFrame.cols - 2;

    // Final Sobel output
    CV_Assert(sobelFrame.type() == CV_8UC1 &&
              sobelFrame.rows == newRows && sobelFrame.cols == newCols);

    // Temporary storage: exactly three complete grayscale rows
    CV_Assert(grayRows.type() == CV_8UC1 &&
              grayRows.rows == 3 && grayRows.cols == coloredFrame.cols);

    // Sobel initially needs grayscale rows 0, 1, and 2
    convertRowToGray(coloredFrame, grayRows, 0, 0);
    convertRowToGray(coloredFrame, grayRows, 1, 1);
    convertRowToGray(coloredFrame, grayRows, 2, 2);

    for (int y = 0; y < newRows; y++)
    {
        // Determine which buffer currently contains each needed row
        int topSlot = y % 3;
        int middleSlot = (y + 1) % 3;
        int bottomSlot = (y + 2) % 3;

        const uchar* grayRowPtrs[3] =
        {
            grayRows.ptr<uchar>(topSlot),
            grayRows.ptr<uchar>(middleSlot),
            grayRows.ptr<uchar>(bottomSlot)
        };

        uchar* outputPtr = sobelFrame.ptr<uchar>(y);

        for (int x = 0; x < newCols; x++)
        {
            int sumX = 0;
            int sumY = 0;

            for (int dy = 0; dy < 3; dy++)
            {
                for (int dx = 0; dx < 3; dx++)
                {
                    uchar pixel = grayRowPtrs[dy][x + dx];

                    sumX += pixel * sobel_Gx[dy][dx];
                    sumY += pixel * sobel_Gy[dy][dx];
                }
            }

            int gradient_magnitude = std::abs(sumX) + std::abs(sumY);

            int clamped = std::clamp(gradient_magnitude, 0, 255);

            outputPtr[x] = static_cast<uchar>(clamped);
        }

        // The oldest grayscale row has received its final use.
        // Replace it with the next required grayscale row.
        int nextColorRow = y + 3;

        if (nextColorRow < coloredFrame.rows)
        {
            convertRowToGray(coloredFrame, grayRows, nextColorRow, topSlot);
        }
    }

    // Output has been written into the caller-owned reusable buffer.
}
