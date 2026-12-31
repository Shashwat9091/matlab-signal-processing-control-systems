% Centered FFT approximation to the continuous-time Fourier transform.
clc; clear; close all;

A = 8;
W = 9;
X= 14;
% ----------- Time Domain -----------
t = -20:0.001:20;
dt = t(2) - t(1);
N = length(t);

% ----------- Signals -----------

% x7(t) = A * e^(-|t|)
x7 = A * exp(-abs(t));

% h(t) = sin(AW t)/(pi t)
h = sin(A * W * t) ./ (pi * t);
h(abs(t) < (t(2)-t(1))/2) = (A * W) / pi; % handle t = 0
% Output y(t) = x7(t) * h(t) (convolution)
% Linear convolution via a zero-padded FFT (avoids quadratic cost).
L = 2*N-1;
y_full = real(ifft(fft(x7,L).*fft(h,L))) * dt;
y = y_full(floor(N/2)+(1:N));

% ----------- Frequency Domain -----------
f = (-floor(N/2):ceil(N/2)-1)/(N*dt); % Frequency (Hz)
w = 2*pi*f;

% Fourier Transforms
X7w = fftshift(fft(ifftshift(x7))) * dt;
Hw = fftshift(fft(ifftshift(h))) * dt;
Yw = fftshift(fft(ifftshift(y))) * dt;

% Magnitudes
magX7 = abs(X7w);
magH = abs(Hw);
magY = abs(Yw);

% ----------- Plotting -----------
figure;

% 1) x7(t)
subplot(3,2,1);
plot(t, x7, 'LineWidth', 1.5);
title('x_7(t) = A e^{-|t|}');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
% 2) |X7(jw)|
subplot(3,2,2);
plot(w, magX7, 'LineWidth', 1.5);
title('|X_7(j\omega)|');
xlabel('Angular frequency (rad/s)'); ylabel('Magnitude');
grid on;

% 3) h(t)
subplot(3,2,3);
plot(t, h, 'LineWidth', 1.5);
title('h(t) = sin(AW t)/(\pi t)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% 4) |H(jw)|
subplot(3,2,4);
plot(w, magH, 'LineWidth', 1.5);
title('|H(j\omega)|');
xlabel('Angular frequency (rad/s)'); ylabel('Magnitude');
grid on;

% 5) y(t)
subplot(3,2,5);
plot(t, y, 'LineWidth', 1.5);
title('y(t) = x_7(t) * h(t)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
% 6) |Y(jw)|
subplot(3,2,6);
plot(w, magY, 'LineWidth', 1.5);
title('|Y(j\omega)|');
xlabel('Angular frequency (rad/s)'); ylabel('Magnitude');
grid on;
