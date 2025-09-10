pkg load image;

% Load fixed image
fixed = im2double(imread('image.png'));

% Simulate moving image (rotated + translated)
moving = imrotate(fixed, 10, 'bilinear', 'crop');
moving = circshift(moving, [10, 15]);

figure;
subplot(1,2,1); imshow(fixed); title('Fixed Image');
subplot(1,2,2); imshow(moving); title('Moving Image');

%% Manual Corresponding Points (replace cpselect)
% Points format: [x y]
mp = [15 30;  60 80;  120 150];   % moving image points
fp = [10 25;  55 75;  115 145];   % fixed image points

% Estimate affine transformation
tform = cp2tform(mp, fp, 'affine');

% Apply transformation to register moving image
registered = imtransform(moving, tform, ...
                         'XData', [1 size(fixed,2)], ...
                         'YData', [1 size(fixed,1)]);

% Display registered result
figure;
imshowpair(fixed, registered, 'montage');
title('Fixed Image (Left) vs Registered Image (Right)');

%% Corner detection (Octave-compatible)
corners1 = corner(fixed, 50);   % top 50 corners
corners2 = corner(moving, 50);

% Display corners on fixed image
figure; imshow(fixed); hold on;
plot(corners1(:,1), corners1(:,2), 'r*');
title('Corners in Fixed Image');

% Display corners on moving image
figure; imshow(moving); hold on;
plot(corners2(:,1), corners2(:,2), 'b*');
title('Corners in Moving Image');

%% Registration Error Map
error_map = abs(fixed - registered);
figure;
imshow(error_map, []);
title('Registration Error Map');

