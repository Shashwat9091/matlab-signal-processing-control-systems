% Centered FFT approximation to the continuous-time Fourier transform.
clc; clear; close all;

A = 8;
W = 9;
X = 14;

% ----------- Time Domain -----------
t = -20:0.01:20; % Time vector

% Original signal x(t)
x = A * (abs(t) <= W/2);

% Scaled & flipped signal x(-2t)
x_scaled = A * (abs(-2*t) <= W/2);

% Convolution x5(t) = 2 * (x(t) * x(-2t))
x5 = 2 * conv(x, x_scaled, 'same') * (t(2)-t(1)); % 'same' to match t-length

% ----------- Frequency Domain -----------
dt = t(2) - t(1);
N = length(t);

f = (-floor(N/2):ceil(N/2)-1)/(N*dt); % Frequency (Hz)
w = 2*pi*f;          % Angular frequency
Xw = fftshift(fft(ifftshift(x)))*dt;
X_scaled_w = fftshift(fft(ifftshift(x_scaled)))*dt;

% Fourier Transform of convolution: multiplication
X5w = Xw .* X_scaled_w * 2;

% Magnitude & Phase
magX5 = abs(X5w);
phaseX5 = angle(X5w);
phaseX5(abs(X5w) < 1e-10*max(abs(X5w))) = NaN;

% ----------- Reconstruction Function -----------
reconstruct = @(Xw, w_lim) ...
   real(fftshift(ifft(ifftshift(Xw .* (abs(w) <= w_lim))))) / dt;

x5_rec_8 = reconstruct(X5w, 8);
x5_rec_80 = reconstruct(X5w, 80);

% ----------- Plotting -----------
figure;

% A) Time signal x5(t)
subplot(5,1,1);
plot(t, x5, 'LineWidth', 1.5);
title('Time: x_5(t) = 2 * (x(t) * x(-2t))');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
% B) Magnitude Spectrum
subplot(5,1,2);
plot(w, magX5, 'LineWidth', 1.5);
title('Magnitude Spectrum of x_5(t)');
xlabel('Angular frequency (rad/s)'); ylabel('|X_5(j\omega)|');
grid on;

% C) Phase Spectrum
subplot(5,1,3);
plot(w, phaseX5, 'LineWidth', 1.5);
title('Phase Spectrum of x_5(t)');
xlabel('Angular frequency (rad/s)'); ylabel('Phase (rad)');
grid on;

% D) Reconstruction (-8 to 8)
subplot(5,1,4);
plot(t, x5_rec_8, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_5(t) (±8 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% E) Reconstruction (-80 to 80)
subplot(5,1,5);
plot(t, x5_rec_80, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_5(t) (±80 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
