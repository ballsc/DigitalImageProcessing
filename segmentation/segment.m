img = imread("gt40.jpg");
img = double(im2gray(img));
close all

% Compute variances with otsu_segment function
[sigma_t_sq, sigma_w_sq, sigma_b_sq, grayscale_values] = otsu_segment(img);

% Find segment thresholds
[max_b, idx_b] = max(sigma_b_sq);
[min_w, idx_w] = min(sigma_w_sq);
[max_bw, idx_bw] = max(sigma_b_sq ./ sigma_w_sq);

threshold_b = grayscale_values(idx_b);
threshold_w = grayscale_values(idx_w);
threshold_bw = grayscale_values(idx_bw);

threshold_thresh = multithresh(img, 1);

% Generate segmented images
segmented_img = img > threshold_b;
matlab_segmented_img = imquantize(img, threshold_thresh, [0, 1]);

% Display results
figure;
subplot(2, 4, [1 2]);
imshow(img, []);
title("Original Black and White Image");
subplot(2, 4, [3 4]);
imshow(segmented_img, []);
title("Original Image Segmented with Otsu's Method");
subplot(2, 4, [6 7]);
imshow(matlab_segmented_img, []);
title("Original Image Segmented with MATLAB Functions");

figure;
plot(grayscale_values(1:numel(grayscale_values)-1), (sigma_w_sq), 'b');
hold on;
plot(grayscale_values(1:numel(grayscale_values)-1), (sigma_b_sq), 'r');
plot(grayscale_values(1:numel(grayscale_values)-1), (sigma_w_sq./sigma_b_sq), 'c');
plot(grayscale_values(1:numel(grayscale_values)-1), sigma_sum, 'g');
yline(sigma_t_sq, 'k--');
xline(threshold_b, 'm--')
ylim([0 6000])
xlabel('Threshold');
ylabel('Variance');
legend('Within', 'Between', 'Within/Between', 'Within + Between', 'Total', 'Calculated Threshold');
grid on;

% Simulate non-uniform illumination
[M, N] = size(img);
L1 = repmat(linspace(0.2, 1, N), M, 1);
ill_img_lr = round(img.*L1);

L2 = repmat(linspace(0.2, 1, M)', 1, N);
ill_img_ud = round(img.*L2);

% Compute variances on non-uniform illumination image
[sigma_t_sq_ill_lr, sigma_w_sq_ill_lr, sigma_b_sq_ill_lr, grayscale_values_ill_lr] = otsu_segment(ill_img_lr);
[sigma_t_sq_ill_ud, sigma_w_sq_ill_ud, sigma_b_sq_ill_ud, grayscale_values_ill_ud] = otsu_segment(ill_img_ud);

% Compute threshold using max b
[max_b_ill_lr, idx_b_ill_lr] = max(sigma_b_sq_ill_lr);
threshold_b_ill_lr = grayscale_values_ill_lr(idx_b_ill_lr);

[max_b_ill_ud, idx_b_ill_ud] = max(sigma_b_sq_ill_ud);
threshold_b_ill_ud = grayscale_values_ill_ud(idx_b_ill_ud);

% Generate Segmented non-uniform illumination image
segmented_img_ill_lr = ill_img_lr > threshold_b_ill_lr;
segmented_img_ill_ud = ill_img_ud > threshold_b_ill_ud;

figure; subplot(2, 2, 1); imshow(ill_img, []);
title("Left-to-Right Illumination Image")
subplot(2, 2, 2); imshow(segmented_img_ill_lr, [])
title("Left-to-Right Illumination Segmented with Otsu's Method")
subplot(2, 2, 3); imshow(ill_img_ud, []);
title("Up-to-Down Illumination Image")
subplot(2, 2, 4); imshow(segmented_img_ill_ud, [])
title("Up-to-Down Illumination Segmented with Otsu's Method")