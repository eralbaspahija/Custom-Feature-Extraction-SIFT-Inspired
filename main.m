clear; clc; close all;

% 1. Load Image
img = imread('images/mosque1.jpg'); % Replace with your image name

% 2. Step 1: Conceptual Design - Create Scale Space
num_levels = 4;
scales = ScaleSpace(img, num_levels, 1.0);

% 3. Step 2: Implementation - Extract Features
[kpts, descs] = FeatureExtractor(scales);

% 4. Visualization
figure;
imshow(img); hold on;
% Plot keypoints from different scales in different colors
scatter(kpts(:,2), kpts(:,1), 30, kpts(:,3), 'filled');
colormap('jet');
title('Detected Multi-Scale Keypoints (Color = Scale)');
colorbar;