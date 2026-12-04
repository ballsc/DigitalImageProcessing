% OTSU_SEGMENT is a function to determine the within-class variance,
% between-class variance, and total variance of an image using Otsu method.
%
% Input: img - image to perform segmentation on
%
% Outputs: sigma_t_sq       - total variance
%          sigma_w_sq       - within-class variance
%          sigma_b_sq       - between-class variance
%          grayscale_values - list of grayscale values in the image

function [sigma_t_sq, sigma_w_sq, sigma_b_sq, grayscale_values] = otsu_segment(img)

arguments (Input)
    img
end

arguments (Output)
    sigma_t_sq
    sigma_w_sq
    sigma_b_sq
    grayscale_values
end

% Compute histogram
grayscale_values = unique(img)';
num_gray_values = numel(grayscale_values);
L = num_gray_values-1;

p = zeros(1, num_gray_values);
for i = 1:num_gray_values
    p(i) = nnz(img == grayscale_values(i))/numel(img);
end

% Compute prior probabilities
p1 = zeros(1, L);
p2 = zeros(1, L);
for k = 1:L
    p1(k) = sum(p(1:k));
    p2(k) = sum(p(k+1:end));
end

% Compute mean 1 and 2
m1 = zeros(1, L);
m2 = zeros(1, L);
for k = 1:L
    for i = 1:k
        m1(k) = m1(k) + grayscale_values(i)*p(i)/p1(k);
    end

    for i = k+1:num_gray_values
        m2(k) = m2(k) + grayscale_values(i)*p(i)/p2(k);
    end
end

% Compute total mean
m_t = sum(grayscale_values.*p);

% Compute class variances
sigma1_sq = zeros(1, L);
sigma2_sq = zeros(1, L);
for k = 1:L
    for i = 1:k
        sigma1_sq(k) = sigma1_sq(k) + ((grayscale_values(i)-m1(k))^2)*p(i)/p1(k);
    end

    for i = k+1:L+1
        sigma2_sq(k) = sigma2_sq(k) + ((grayscale_values(i)-m2(k))^2)*p(i)/p2(k);
    end
end

% Compute within and between class variances
sigma_w_sq = zeros(1, L);
sigma_b_sq = zeros(1, L);
for k = 1:L
    sigma_w_sq(k) = p1(k)*sigma1_sq(k) + p2(k)*sigma2_sq(k);
    sigma_b_sq(k) = p1(k)*(m1(k) - m_t)^2 + p2(k)*(m2(k) - m_t)^2;
end

% Compute total variance
sigma_t_sq = sum((grayscale_values-m_t).^2.*p);

end