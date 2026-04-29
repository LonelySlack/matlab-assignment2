%% 1. Load the image (Average Filtering with Boundary Options)
I = imread('text.png');

%% 2. Create a 3x3 averaging filter
h = fspecial('average', [3 3]);

%% 3. Apply the filter using three boundary options
A1 = imfilter(I, h, 'replicate');
A2 = imfilter(I, h, 'symmetric');
A3 = imfilter(I, h, 'circular');

%% 4. Display all results for comparison
figure;
subplot(2,2,1), imshow(I), title('Original');
subplot(2,2,2), imshow(A1), title('Boundary: Replicate');
subplot(2,2,3), imshow(A2), title('Boundary: Symmetric');
subplot(2,2,4), imshow(A3), title('Boundary: Circular');
%% Read images (Denoising with Mean and Median Filters)
I1 = imread('cameraman.tif');
I2 = imread('eight.tif');

%% Add Gaussian noise
I1n = imnoise(I1, 'gaussian', 0, 0.02);
I2n = imnoise(I2, 'gaussian', 0, 0.02);

%% Create a 3x3 average filter
h = fspecial('average', [3 3]);

%% Apply mean and median filters
I1_mean = imfilter(I1n, h, 'replicate');
I1_median = medfilt2(I1n);

I2_mean = imfilter(I2n, h, 'replicate');
I2_median = medfilt2(I2n);

%% Display results for cameraman.tif
figure;
subplot(2,3,1), imshow(I1), title('Original (Cameraman)');
subplot(2,3,2), imshow(I1n), title('Noisy (Gaussian)');
subplot(2,3,3), imshow(I1_mean), title('Mean Filtered');
subplot(2,3,4), imshow(I1_median), title('Median Filtered');

%% Display results for eight.tif
figure;
subplot(2,3,1), imshow(I2), title('Original (Eight)');
subplot(2,3,2), imshow(I2n), title('Noisy (Gaussian)');
subplot(2,3,3), imshow(I2_mean), title('Mean Filtered');
subplot(2,3,4), imshow(I2_median), title('Median Filtered');
%% Read the image (Small Object Removal from Binary Image)
I = imread('coins.png');

%% Check if image is RGB, convert only if necessary
if size(I,3) == 3
    grayI = rgb2gray(I);
else
    grayI = I; % Already grayscale
end

%% Convert to binary image using automatic thresholding
BW = imbinarize(grayI);

%% Remove small unwanted regions (objects smaller than 50 pixels)
BW_clean = bwareaopen(BW, 50);

% Alternatively, you can use morphological operations:
% se = strel('disk', 2);
% BW_clean = imopen(imclose(BW, se), se);

%% Display before and after results
figure;
subplot(1,2,1), imshow(BW), title('Before: Original Binary Image');
subplot(1,2,2), imshow(BW_clean), title('After: Small Objects Removed');
sgtitle('Small Object Removal Using Morphological Operations');
%% Read image (Image Sharpening with Laplacian and Unsharp Mask)
I = imread('moon.tif');

%% Define filters
h1 = fspecial('laplacian', 0.2);
h2 = fspecial('unsharp');

%% Apply filters
lap = imfilter(I, h1, 'replicate');
unsharp = imfilter(I, h2, 'replicate');

%% Display results side by side
figure;
subplot(1,3,1), imshow(I), title('Original Image');
subplot(1,3,2), imshow(lap), title('Laplacian Filtered');
subplot(1,3,3), imshow(unsharp), title('Unsharp Masked');
sgtitle('Comparison of Laplacian and Unsharp Filtering');

%% Save sharpened images for report
imwrite(lap, 'moon_laplacian_sharpened.png');
imwrite(unsharp, 'moon_unsharp_sharpened.png');
%% Step 1: Read image (Multi-step Enhancement of Skeleton Image)
I = imread('Skeleton.tif'); % Use your skeleton image file
if size(I,3) == 3
    I = rgb2gray(I);        % Ensure grayscale
end

I = im2double(I);           % Convert to double for arithmetic

%% Step a: Apply Laplacian filter to highlight edges
lap_filter = fspecial('laplacian', 0.2);
I_lap = imfilter(I, lap_filter, 'replicate');

%% Step b: Produce a sharpened image using Laplacian result
I_sharp = I - I_lap;

%% Step c: Apply Sobel gradient on the original image
sobel_filter = fspecial('sobel');
I_sobel = imfilter(I, sobel_filter, 'replicate');

%% Step d: Smooth the Sobel image with a 5x5 average filter
avg_filter = fspecial('average', [5 5]);
I_smooth = imfilter(I_sobel, avg_filter, 'replicate');

%% Step e: Multiply sharpened and smoothed images to form a mask
I_mask = I_sharp .* I_smooth;

%% Step f: Add the mask to the original image for enhancement
I_enhanced = I + I_mask;

%% Step g: Apply power-law (gamma) transformation (y = 0.6)
gamma = 0.6;
I_final = imadjust(I_enhanced, [], [], gamma);

%% Display intermediate results
figure;
subplot(3,3,1), imshow(I), title('Original Image');
subplot(3,3,2), imshow(I_lap), title('Laplacian Output');
subplot(3,3,3), imshow(I_sharp), title('Sharpened Image');

subplot(3,3,4), imshow(I_sobel), title('Sobel Gradient');
subplot(3,3,5), imshow(I_smooth), title('Smoothed Sobel');
subplot(3,3,6), imshow(I_mask), title('Mask (Sharpened x Smoothed)');

subplot(3,3,7), imshow(I_enhanced), title('Enhanced Image');
subplot(3,3,8), imshow(I_final), title(['Final (Gamma = ', num2str(gamma), ')']);

sgtitle('Multi-step Enhancement of Skeleton Image');
%% Step 1: Read binary image (Noise Removal Using Morphological Opening and Closing)
I = imread('text.png'); % or use 'eight.tif' after thresholding

% If image is grayscale, convert to binary
if ~islogical(I)
    I = imbinarize(I);
end

%% Step 2: Create disk structuring element (radius = 2)
se = strel('disk', 2);

%% Step 3: Apply morphological closing
I_closed = imclose(I, se);

%% Step 4: Apply morphological opening
I_clean = imopen(I_closed, se);

%% Step 5: Display results
figure;

subplot(1,3,1);
imshow(I);
title('Original Binary Image');

subplot(1,3,2);
imshow(I_closed);
title('After Closing');

subplot(1,3,3);
imshow(I_clean);
title('After Closing + Opening (Final Cleaned)');

sgtitle('Noise Removal Using Morphological Operations');
%% Step 1: Read image (Hole Filling in Shapes)
I = imread('circles.png');

%% Step 2: Convert to binary (if not already)
if ~islogical(I)
    I = imbinarize(I);
end

%% Step 3: Apply hole filling
I_filled = imfill(I, 'holes');

%% Step 4: Display results
figure;
subplot(1,2,1);
imshow(I);
title('Original Binary Image');

subplot(1,2,2);
imshow(I_filled);
title('Hole-Filled Image');

sgtitle('Hole Filling in Shapes');
%% Step 1: Read image (Skeletonisation and Boundary Extraction)
I = imread('circles.png');

%% Step 2: Convert to binary if necessary
if ~islogical(I)
    BW = imbinarize(I);
else
    BW = I;
end

%% Step 3: Skeletonisation using bwmorph
BW_skel = bwmorph(BW, 'skel', Inf);

%% Step 4: Boundary extraction using bwperim
BW_boundary = bwperim(BW);

%% Step 5: Display results
figure;

subplot(1,3,1);
imshow(BW);
title('Original Binary Image');

subplot(1,3,2);
imshow(BW_skel);
title('Skeletonised Image');

subplot(1,3,3);
imshow(BW_boundary);
title('Boundary Extraction');

sgtitle('Skeletonisation and Boundary Extraction');