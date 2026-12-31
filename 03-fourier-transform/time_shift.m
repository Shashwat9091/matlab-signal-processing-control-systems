% Centered FFT approximation to the continuous-time Fourier transform.
clc; clear; close all;
A = 8;
W = 9;
X = 14;

% ----------- Time Domain -----------
t = -20:0.01:20; % Larger range to capture shift

% Original signal x(t)
x = A * (abs(t) <= W/2);

% Shifted signal x1(t) = x(t - X)
x1 = A * (abs(t - X) <= W/2);

% ----------- Frequency Domain -----------
dt = t(2) - t(1);
N = length(t);

f = (-floor(N/2):ceil(N/2)-1)/(N*dt); % Frequency (Hz)
w = 2*pi*f;          % Angular frequency

Xw = fftshift(fft(ifftshift(x)))*dt;
X1w = fftshift(fft(ifftshift(x1)))*dt;

% Magnitude & Phase
magX1 = abs(X1w);
phaseX1 = angle(X1w);
phaseX1(abs(X1w) < 1e-10*max(abs(X1w))) = NaN;

% ----------- Reconstruction Function -----------
reconstruct = @(Xw, w_lim) ...
   real(fftshift(ifft(ifftshift(Xw .* (abs(w) <= w_lim))))) / dt;

x1_rec_8 = reconstruct(X1w, 8);
x1_rec_80 = reconstruct(X1w, 80);

% ----------- Plotting -----------
figure;

% A) Time signal x1(t)
subplot(5,1,1);
plot(t, x1, 'LineWidth', 1.5);
title('Time: x_1(t) = x(t - X)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% B) Magnitude Spectrum
subplot(5,1,2);
plot(w, magX1, 'LineWidth', 1.5);
title('Magnitude Spectrum of x_1(t)');
xlabel('Angular frequency (rad/s)'); ylabel('|X_1(j\omega)|');
grid on;

% C) Phase Spectrum
subplot(5,1,3);
plot(w, phaseX1, 'LineWidth', 1.5);
title('Phase Spectrum of x_1(t)');
xlabel('Angular frequency (rad/s)'); ylabel('Phase (rad)');
grid on;

% D) Reconstruction (-8 to 8)
subplot(5,1,4);
plot(t, x1_rec_8, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_1(t) (±8 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% E) Reconstruction (-80 to 80)
subplot(5,1,5);
plot(t, x1_rec_80, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_1(t) (±80 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
