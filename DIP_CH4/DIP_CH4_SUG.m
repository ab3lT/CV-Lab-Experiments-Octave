pkg load image;
img = imread('image.png');
% Read input image
%{
img = imread('image.png');
gray = rgb2gray(img);
binary_img = im2bw(gray, 0.5);

figure; imshow(binary_img); title('Original Binary Image');
%}
%% 1. Different Structuring Elements (disk, diamond) and Comparison
img = imread('image.png');
se_disk = strel('disk', 5);
se_diamond = strel('diamond', 5);  % similar to disk

dilated_disk = imdilate(binary_img, se_disk);
dilated_diamond = imdilate(binary_img, se_diamond);

figure;
subplot(1,2,1); imshow(dilated_disk); title('Dilation with Disk SE');
subplot(1,2,2); imshow(dilated_diamond); title('Dilation with Diamond SE');
%{
%% 2. Opening and Closing on a Noisy Image
% Add salt & pepper noise
noisy_img = imnoise(binary_img, 'salt & pepper', 0.05);

opened_img = imopen(noisy_img, se_disk);
closed_img = imclose(noisy_img, se_disk);

figure;
subplot(1,3,1); imshow(noisy_img); title('Noisy Image');
subplot(1,3,2); imshow(opened_img); title('After Opening (Noise Removed)');
subplot(1,3,3); imshow(closed_img); title('After Closing (Gaps Filled)');

%% 3. Morphological Operations for Text Segmentation
doc_img = imread('document.png'); % Use a scanned text image
gray_doc = rgb2gray(doc_img);
binary_doc = im2bw(gray_doc, 0.6);

% Use closing to connect broken text strokes
se_line = strel('line', 5, 0); % horizontal line SE
closed_text = imclose(binary_doc, se_line);

% Use opening to remove small noise
se_small = strel('disk', 2);
clean_text = imopen(closed_text, se_small);

figure;
subplot(1,3,1); imshow(binary_doc); title('Original Binary Document');
subplot(1,3,2); imshow(closed_text); title('After Closing (Text Connected)');
subplot(1,3,3); imshow(clean_text); title('After Opening (Noise Removed)');

