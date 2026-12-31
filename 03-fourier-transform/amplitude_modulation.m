% Centered FFT approximation to the continuous-time Fourier transform.
clc; clear; close all;
A = 8;
W = 9;
X = 14;

% ----------- Time Domain -----------
t = -20:0.001:20; % Fine resolution for modulation

% Original signal x(t)
x = A * (abs(t) <= W/2);

% Modulated signal x3(t) = x(t) * cos(10*W*t)
x3 = x .* cos(10 * W * t);

% ----------- Frequency Domain -----------
dt = t(2) - t(1);
N = length(t);

f = (-floor(N/2):ceil(N/2)-1)/(N*dt); % Frequency (Hz)
w = 2*pi*f;          % Angular frequency

Xw = fftshift(fft(ifftshift(x)))*dt;
X3w = fftshift(fft(ifftshift(x3)))*dt;

% Magnitude & Phase
magX3 = abs(X3w);
phaseX3 = angle(X3w);
phaseX3(abs(X3w) < 1e-10*max(abs(X3w))) = NaN;

% ----------- Reconstruction Function -----------
reconstruct = @(Xw, w_lim) ...
   real(fftshift(ifft(ifftshift(Xw .* (abs(w) <= w_lim))))) / dt;

x3_rec_8 = reconstruct(X3w, 8);
x3_rec_80 = reconstruct(X3w, 80);

% ----------- Plotting -----------
figure;

% A) Time signal x3(t)
subplot(5,1,1);
plot(t, x3, 'LineWidth', 1.5);
title('Time: x_3(t) = x(t) \cdot cos(10 W t)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% B) Magnitude Spectrum
subplot(5,1,2);
plot(w, magX3, 'LineWidth', 1.5);
title('Magnitude Spectrum of x_3(t)');
xlabel('Angular frequency (rad/s)'); ylabel('|X_3(j\omega)|');
grid on;

% C) Phase Spectrum
subplot(5,1,3);
plot(w, phaseX3, 'LineWidth', 1.5);
title('Phase Spectrum of x_3(t)');
xlabel('Angular frequency (rad/s)'); ylabel('Phase (rad)');
grid on;

% D) Reconstruction (-8 to 8)
subplot(5,1,4);
plot(t, x3_rec_8, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_3(t) (±8 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% E) Reconstruction (-80 to 80)
subplot(5,1,5);
plot(t, x3_rec_80, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_3(t) (±80 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
