% noise_analysis.m
% Add Gaussian noise and evaluate image quality

clear; clc; close all;

img = phantom(256);

% Add Gaussian noise
noise_std = 0.05;
noisy_img = img + noise_std * randn(size(img));

% Compute MSE
mse_val = mean((img(:) - noisy_img(:)).^2);

% Compute SSIM
ssim_val = ssim(noisy_img, img);

figure;
subplot(1,2,1);
imshow(img, []);
title('Original Image');

subplot(1,2,2);
imshow(noisy_img, []);
title('Noisy Image');

disp(['MSE: ', num2str(mse_val)]);
disp(['SSIM: ', num2str(ssim_val)]);