% Centered FFT approximation to the continuous-time Fourier transform.
clc; clear; close all;

A = 8;
W = 9;
X = 14;

% ----------- Time Domain -----------
t = -20:0.01:20; % Extended range to see shift and reversal

% Original signal x(t)
x = A * (abs(t) <= W/2);

% Time-reversed & shifted signal x2(t) = x(X - t)
x2 = A * (abs((X - t)) <= W/2);

% ----------- Frequency Domain -----------
dt = t(2) - t(1);
N = length(t);

f = (-floor(N/2):ceil(N/2)-1)/(N*dt); % Frequency (Hz)
w = 2*pi*f;          % Angular frequency

Xw = fftshift(fft(ifftshift(x)))*dt;
X2w = fftshift(fft(ifftshift(x2)))*dt;
% Magnitude & Phase
magX2 = abs(X2w);
phaseX2 = angle(X2w);
phaseX2(abs(X2w) < 1e-10*max(abs(X2w))) = NaN;

% ----------- Reconstruction Function -----------
reconstruct = @(Xw, w_lim) ...
   real(fftshift(ifft(ifftshift(Xw .* (abs(w) <= w_lim))))) / dt;

x2_rec_8 = reconstruct(X2w, 8);
x2_rec_80 = reconstruct(X2w, 80);

% ----------- Plotting -----------
figure;

% A) Time signal x2(t)
subplot(5,1,1);
plot(t, x2, 'LineWidth', 1.5);
title('Time: x_2(t) = x(X - t)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% B) Magnitude Spectrum
subplot(5,1,2);
plot(w, magX2, 'LineWidth', 1.5);
title('Magnitude Spectrum of x_2(t)');
xlabel('Angular frequency (rad/s)'); ylabel('|X_2(j\omega)|');
grid on;
% C) Phase Spectrum
subplot(5,1,3);
plot(w, phaseX2, 'LineWidth', 1.5);
title('Phase Spectrum of x_2(t)');
xlabel('Angular frequency (rad/s)'); ylabel('Phase (rad)');
grid on;

% D) Reconstruction (-8 to 8)
subplot(5,1,4);
plot(t, x2_rec_8, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_2(t) (±8 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% E) Reconstruction (-80 to 80)
subplot(5,1,5);
plot(t, x2_rec_80, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_2(t) (±80 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
