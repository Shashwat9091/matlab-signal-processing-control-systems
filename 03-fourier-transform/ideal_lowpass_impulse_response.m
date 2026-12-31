% Centered FFT approximation to the continuous-time Fourier transform.
clc; clear; close all;
A = 8;
W = 9;
X = 14; % (not used here)

% ----------- Time Domain -----------
t = -20:0.001:20;

% Handle t = 0 separately to avoid division by zero
x6 = sin(A * W * t) ./ (pi * t);
x6(abs(t) < (t(2)-t(1))/2) = (A * W) / pi; % limit value

% ----------- Frequency Domain -----------
dt = t(2) - t(1);
N = length(t);

f = (-floor(N/2):ceil(N/2)-1)/(N*dt); % Frequency (Hz)
w = 2*pi*f;          % Angular frequency

X6w = fftshift(fft(ifftshift(x6)))*dt;

% Magnitude & Phase
magX6 = abs(X6w);
phaseX6 = angle(X6w);
phaseX6(abs(X6w) < 1e-10*max(abs(X6w))) = NaN;
% ----------- Reconstruction Function -----------
reconstruct = @(Xw, w_lim) ...
   real(fftshift(ifft(ifftshift(Xw .* (abs(w) <= w_lim))))) / dt;

x6_rec_8 = reconstruct(X6w, 8);
x6_rec_80 = reconstruct(X6w, 80);

% ----------- Plotting -----------
figure;

% A) Time signal x6(t)
subplot(5,1,1);
plot(t, x6, 'LineWidth', 1.5);
title('Time: x_6(t) = sin(AW t) / (\pi t)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% B) Magnitude Spectrum
subplot(5,1,2);
plot(w, magX6, 'LineWidth', 1.5);
title('Magnitude Spectrum of x_6(t)');
xlabel('Angular frequency (rad/s)'); ylabel('|X_6(j\omega)|');
grid on;

% C) Phase Spectrum
subplot(5,1,3);
plot(w, phaseX6, 'LineWidth', 1.5);
title('Phase Spectrum of x_6(t)');
xlabel('Angular frequency (rad/s)'); ylabel('Phase (rad)');
grid on;

% D) Reconstruction (-8 to 8)
subplot(5,1,4);
plot(t, x6_rec_8, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_6(t) (±8 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% E) Reconstruction (-80 to 80)
subplot(5,1,5);
plot(t, x6_rec_80, 'LineWidth', 1.5);
title('Band-limited reconstruction of x_6(t) (±80 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
