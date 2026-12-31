% --- Q1: Continuous-Time Signals ---
clear; clc; close all;

 % Fixed example parameters (personal identifier omitted)
M = 2; N = 4; A = 9; B = -7;

% 3. Time Vector Configuration
dt = 0.01;
t = -20:dt:25;

% 4. Define original signal a(t)
a_t = zeros(size(t));
a_t(t >= 0 & t <= 2) = 0.5 * t(t >= 0 & t <= 2);

% 5. Define original signal b(t)
b_t = zeros(size(t));
b_t(t >= 0 & t < 3) = 1;
b_t(t >= 3 & t < 5) = -1;
b_t(t >= 5 & t < 6) = 1;
b_t(t >= 6 & t <= 7) = -1;

% A. Plot x(t) = a(Mt/N - 2)
tau_x = (M*t)/N - 2;
x_t = zeros(size(t));
x_t(tau_x >= 0 & tau_x <= 2) = 0.5 * tau_x(tau_x >= 0 & tau_x <= 2);

% B. Plot h(t) = sgn(t) * b(t)
sgn_t = A .* (t > 0) + B .* (t < 0);
h_t = sgn_t .* b_t;

% C & D. Convolutions: y(t) = x(t)*h(t) and y1(t) = h(t)*x(t)
y_t = conv(x_t, h_t) * dt;
y1_t = conv(h_t, x_t) * dt;
assert(max(abs(y_t-y1_t)) < 1e-10, 'Convolution commutativity check failed');
t_y = 2*t(1) + (0:numel(y_t)-1)*dt;
% E. Find Energy of y(t)
Energy_y_cont = sum(abs(y_t).^2) * dt;
fprintf('E: %f\n', Energy_y_cont);

% --- Plotting ---
figure('Name', 'Q1 Continuous Time', 'Position', [100, 100, 800, 600]);
subplot(3,2,1);
plot(t, x_t, 'b', 'LineWidth', 2);
title('x(t)');
xlabel('t');
 ylabel('x(t)');
grid on;
axis([-5 15 -1 2]);

subplot(3,2,2);
plot(t, h_t, 'r', 'LineWidth', 2);
title('h(t)');
 xlabel('t');
 ylabel('h(t)');
grid on; axis([-5 15 -10 10]);
subplot(3,2,[3,4]);
plot(t_y, y_t, 'k', 'LineWidth', 2);
title('y(t) = x(t) * h(t)');
xlabel('t');
ylabel('y(t)');
grid on; axis([-5 25 min(y_t)-1 max(y_t)+1]);
subplot(3,2,[5,6]);
plot(t_y, y1_t, 'm', 'LineWidth', 2);
title('y_1(t) = h(t) * x(t)');
xlabel('t');
ylabel('y_1(t)');
grid on;
axis([-5 25 min(y1_t)-1 max(y1_t)+1]);
