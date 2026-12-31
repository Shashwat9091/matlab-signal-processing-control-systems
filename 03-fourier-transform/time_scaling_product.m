% Centered FFT approximation to the continuous-time Fourier transform.
clc; clear; close all;
A = 8;
W = 9;
X = 14;

% ----------- Time Domain -----------
t = -10:0.001:10; % Include the complete support of both original and scaled pulses

% Original signal x(t)
x = A * (abs(t) <= W/2);

% Scaled signal x(X*t)
x_scaled = A * (abs(X*t) <= W/2);

% Multiplied signal x4(t) = x(t) * x(X*t)
x4 = x .* x_scaled;

% ----------- Frequency Domain -----------
dt = t(2) - t(1);
N = length(t);

f = (-floor(N/2):ceil(N/2)-1)/(N*dt); % Frequency (Hz)
w = 2*pi*f;          % Angular frequency

Xw = fftshift(fft(ifftshift(x)))*dt;
X4w = fftshift(fft(ifftshift(x4)))*dt;

% Magnitude & Phase
magX4 = abs(X4w);
phaseX4 = angle(X4w);
phaseX4(abs(X4w) < 1e-10*max(abs(X4w))) = NaN;

% ----------- Reconstruction Function -----------
reconstruct = @(Xw, w_lim) ...
   real(fftshift(ifft(ifftshift(Xw .* (abs(w) <= w_lim))))) / dt;

x4_rec_8 = reconstruct(X4w, 8);
x4_rec_80 = reconstruct(X4w, 80);

% ----------- Plotting -----------
figure;

% A) Time signal x4(t)
subplot(5,1,1);
plot(t, x4, 'LineWidth', 1.5);
title('Time: x_4(t) = x(t) \cdot x(X t)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% B) Magnitude Spectrum
subplot(5,1,2);
plot(w, magX4, 'LineWidth', 1.5);
title('Magnitude Spectrum of x_4(t)');
xlabel('Angular frequency (rad/s)'); ylabel('|X_4(j\omega)|');
grid on;

% C) Phase Spectrum
subplot(5,1,3);
plot(w, phaseX4, 'LineWidth', 1.5);
title('Phase Spectrum of x_4(t)');
xlabel('Angular frequency (rad/s)'); ylabel('Phase (rad)');
grid on;

% D) Reconstruction (-8 to 8)
subplot(5,1,4);
plot(t, x4_rec_8, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_4(t) (±8 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% E) Reconstruction (-80 to 80)
subplot(5,1,5);
plot(t, x4_rec_80, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_4(t) (±80 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
