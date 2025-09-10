pkg load image;

# Load image
img = imread('image.png');
img = im2double(img);
imshow(img);
title('Original Image');

# --- Averaging (Box) Filter ---
kernel = ones(3,3)/9;
avg_filtered = imfilter(img, kernel);
figure, imshow(avg_filtered);
title('Averaging Filter (3x3)');

# --- Gaussian Filter ---
# Create a Gaussian kernel
sigma = 1;   # standard deviation
hsize = 5;   # kernel size (5x5 is typical)
gaussian_kernel = fspecial("gaussian", hsize, sigma);

# Apply Gaussian filter
gauss_filtered = imfilter(img, gaussian_kernel, "replicate");
figure, imshow(gauss_filtered);
title('Gaussian Filter (Sigma = 1)');
