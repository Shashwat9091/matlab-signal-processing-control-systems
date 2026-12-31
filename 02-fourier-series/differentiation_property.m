% differentiation property
clear; clc; close all;
t = -6:0.01:6;
fundamental_period = 4;
w0 = (2 * pi) / fundamental_period;
x = double(mod(t + 1, fundamental_period) < 2);
figure('Color', [0.1 0.1 0.1]);
subplot(3, 1, 1);
plot(t, x, 'Color', [0 0.6 1], 'LineWidth', 1.5);
set(gca, 'Color', [0.1 0.1 0.1], 'XColor', 'w', 'YColor', 'w');
ylim([-1 1.5]);
xlim([-6 6]);
grid on;
title('Original Signal x(t)', 'Color', 'w');
xlabel('Time(s)', 'Color', 'w');
ylabel('Amplitude', 'Color', 'w');
dx = zeros(size(t));
for i = 2:length(t)
    if x(i) > x(i-1)
        dx(i) = 1/(t(2)-t(1));
    elseif x(i) < x(i-1)
        dx(i) = -1/(t(2)-t(1));
    end
end
subplot(3, 1, 2);
plot(t, dx, 'Color', [0 0.6 1], 'LineWidth', 1.5);
set(gca, 'Color', [0.1 0.1 0.1], 'XColor', 'w', 'YColor', 'w');
ylim([-110 110]);
xlim([-6 6]);
grid on;
title('Sampled derivative (finite difference)', 'Color', 'w');
xlabel('Time(s)', 'Color', 'w');
ylabel('Amplitude', 'Color', 'w');
dx_rec = zeros(size(t));
for k = -50:50
    if k ~= 0
        ak = sin(k * pi / 2) / (k * pi);
        dx_rec = dx_rec + (1j * k * w0 * ak) * exp(1j * k * w0 * t);
    end
end
subplot(3, 1, 3);
plot(t, real(dx_rec), 'Color', [0 0.6 1], 'LineWidth', 1.5);
set(gca, 'Color', [0.1 0.1 0.1], 'XColor', 'w', 'YColor', 'w');
ylim([-110 110]);
xlim([-6 6]);
grid on;
title('Derivative using jkw_0 a_k', 'Color', 'w');
xlabel('Time(s)', 'Color', 'w');
ylabel('Amplitude', 'Color', 'w');
