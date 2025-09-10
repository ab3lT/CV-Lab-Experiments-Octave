
#Load Required Package and Imagepkg load image;
img = im2double(imread('image.png'));
%{
imshow(img);
%}
#title('Original Image');
%{
#Applying 2D Fourier Transform
F = fft2(img);
F_shifted = fftshift(F);
F_magnitude = log(1 + abs(F_shifted));
imshow(F_magnitude, []);
title('Magnitude Spectrum of DFT');
%}
%{
#Inverse Fourier Transform
reconstructed = real(ifft2(F));
imshow(reconstructed);
title('Reconstructed Image from DFT');
%}
pkg load signal

img = rgb2gray(img);
img = im2double(img);

function out = dct2_custom(in)
    out = dct(dct(in)')';
end

function out = idct2_custom(in)
    out = idct(idct(in)')';
end

# Applying DCT
dct_img = dct2_custom(img);
#imshow(log(abs(dct_img) + 1), []);
#title('DCT Coefficients');

# Inverse DCT
reconstructed_dct = idct2_custom(dct_img);
#imshow(reconstructed_dct, []);
#title('Reconstructed Image from DCT');


F_filtered = F;
[m, n] = size(F);
F_filtered(1:20, :) = 0;  % zero out low rows
F_filtered(:, 1:20) = 0;
reconstructed_filtered = real(ifft2(F_filtered));
imshow(reconstructed_filtered);
title('Image with High-Frequency Components Removed');


