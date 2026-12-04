% Define two classes
C1 = [1 2 3 4 5];
C2 = [6 7 8 9 10];

% Combine the classes
X = [C1 C2];

% Number of observations
N1 = length(C1);
N2 = length(C2);
N = N1 + N2;

% Class probabilities
p1 = N1/N;
p2 = N2/N;

% Class means and total mean
m1 = mean(C1);
m2 = mean(C2);

% Individual class variances
sigma1_sq = var(C1, 1);
sigma2_sq = var(C2, 1);

% Total mean
m_t = mean(X);

% Within-class variance
sigma_w_sq = p1*sigma1_sq + p2*sigma2_sq;

% Between-class variance
sigma_b_sq = p1*(m1-m_t)^2 + p2*(m2-m_t)^2;

% Total variance
sigma_t_sq = var(X, 1);

% Display results
fprintf('Within-class variance  = %.4f\n', sigma_w_sq);
fprintf('Between-class variance = %.4f\n', sigma_b_sq);
fprintf('Total variance         = %.4f\n', sigma_t_sq);
fprintf('Sum of W and B         = %.4f\n', sigma_w_sq + sigma_b_sq);

% Verify the equality
error = abs(sigma_w_sq + sigma_b_sq - sigma_t_sq)

% Graphical demonstration
close all;
figure;
bar([sigma_w_sq, sigma_b_sq, ...
    sigma_w_sq + sigma_b_sq, sigma_t_sq]);
set(gca, 'XTickLabel', {'Within', 'Between', ...
    'Within + Between', 'Total'});
ylabel('Variance');
title('Verification of Total Variance');
grid on;
