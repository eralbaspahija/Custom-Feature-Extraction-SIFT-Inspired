%% Part 4: Evaluation - Comparison with DoG (Clean Version)
clear; clc; close all;

folderName = 'ASSIGNMENT_2_ERALBA_SPAHIJA/results/';
if ~exist(folderName, 'dir'), mkdir(folderName); end

% Load image
img = imread('images/mosque3.jpg');
if size(img, 3) == 3, grayImg = im2double(rgb2gray(img)); else, grayImg = im2double(img); end

%% 1. RUN YOUR CUSTOM METHOD
tic;
scales = ScaleSpace(img, 4, 1.0);
[custom_kpts, ~] = FeatureExtractor(scales);
custom_time = toc;

%% 2. RUN "SIFT-LIKE" DoG
tic;
g1 = imgaussfilt(grayImg, 1.6);
g2 = imgaussfilt(grayImg, 1.6 * sqrt(2));
dog = g2 - g1; 
sift_like_points = imregionalmax(dog) & (dog > 0.01); 
[row, col] = find(sift_like_points);
dog_time = toc;

%% VISUAL COMPARISON (FIXED PADDING)
h = figure('Name', 'Custom vs DoG Comparison', 'Color', 'w');

% Left Subplot: Custom
subplot(1,2,1);
imshow(img); hold on;
plot(custom_kpts(:,2), custom_kpts(:,1), 'r.', 'MarkerSize', 8);
title(['Custom Method: ', num2str(size(custom_kpts,1)), ' pts']);
axis tight; % Removes extra padding around the image

% Right Subplot: DoG
subplot(1,2,2);
imshow(img); hold on;
plot(col, row, 'b.', 'MarkerSize', 8);
title(['DoG Method: ', num2str(length(row)), ' pts']);
axis tight; 

% Final touch: Use 'tiledlayout' if you have a newer MATLAB for even better spacing
% or simply adjust the paper position for saving
set(h, 'Units', 'Inches');
pos = get(h, 'Position');
set(h, 'PaperPositionMode', 'Auto', 'PaperUnits', 'Inches', 'PaperSize', [pos(3), pos(4)]);

% Save with high resolution and no borders
exportgraphics(h, fullfile(folderName, 'compare_with_sift.png'), 'Resolution', 300);

fprintf('Graphs saved. Custom Time: %.4f s | DoG Time: %.4f s\n', custom_time, dog_time);