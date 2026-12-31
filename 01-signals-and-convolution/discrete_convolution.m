% --- Q2: Discrete-Time Sequences ---

clear; clc; close all;

 % Fixed example parameters (personal identifier omitted)
M = 2; N = 4;

% 3. Discrete Time Vector Configuration

n = -30:60;

% A. Plot x[n] = a[n/M + 6]

x_n = zeros(size(n));

for k = 1:length(n)

  idx_a = n(k)/M + 6;

  if mod(idx_a, 1) == 0 && idx_a >= -4 && idx_a <= 4

      x_n(k) = 5 - abs(idx_a);

  end

end

% B. Plot h[n] = b[n/N - 6]

h_n = zeros(size(n));

for k = 1:length(n)

  idx_b = n(k)/N - 6;

  if mod(idx_b, 1) == 0

      if (idx_b >= -7 && idx_b <= -5) || (idx_b >= 0 && idx_b <= 3)

        h_n(k) = 1;

      elseif (idx_b >= -4 && idx_b <= -1) || (idx_b >= 4 && idx_b <= 7)
        h_n(k) = -1;

      end

  end

end

% C & D. Convolutions: y[n] and y1[n]

y_n = conv(x_n, h_n);

y1_n = conv(h_n, x_n);
assert(isequal(y_n,y1_n), 'Convolution commutativity check failed');

n_y = (n(1)+n(1)) : (n(end)+n(end));

% E. Find Energy of y[n]

Energy_y_disc = sum(abs(y_n).^2);

fprintf('E: %f\n', Energy_y_disc);

% --- Plotting ---

figure('Name', 'Q2 Discrete Time', 'Position', [150, 150, 800, 600]);

subplot(3,2,1);

stem(n, x_n, 'b', 'filled', 'LineWidth', 1.5);

title('x[n]');

xlabel('n');

ylabel('x[n]');

grid on;

axis([-25 5 -1 6]);

subplot(3,2,2);

stem(n, h_n, 'r', 'filled', 'LineWidth', 1.5);

title('h[n]');

xlabel('n');

ylabel('h[n]');

grid on;

axis([-10 55 -2 2]);

subplot(3,2,[3,4]);

stem(n_y, y_n, 'k', 'filled', 'LineWidth', 1.5);
title('y[n] = x[n] * h[n]');

xlabel('n');

ylabel('y[n]');

grid on;

axis([-30 60 min(y_n)-5 max(y_n)+5]);

subplot(3,2,[5,6]);

stem(n_y, y1_n, 'm', 'filled', 'LineWidth', 1.5);

title('y_1[n] = h[n] * x[n]'); xlabel('n'); ylabel('y_1[n]');

grid on;

axis([-30 60 min(y1_n)-5 max(y1_n)+5]);
