% Centered FFT approximation to the continuous-time Fourier transform.
clc; clear; close all;

A = 8;
W = 9;
X = 14;

% ----------- Time Domain Signal -----------
t = -10:0.01:10;

% rect(t/W) definition
x = A * (abs(t) <= W/2);
% ----------- Frequency Domain -----------
dt = t(2) - t(1);
N = length(t);
f = (-floor(N/2):ceil(N/2)-1)/(N*dt); % Frequency axis (Hz)
w = 2*pi*f;            % Angular frequency

Xw = fftshift(fft(ifftshift(x)))*dt;    % Fourier Transform

% Magnitude and Phase
magX = abs(Xw);
phaseX = angle(Xw);
phaseX(abs(Xw) < 1e-10*max(abs(Xw))) = NaN;

% ----------- Reconstruction Function -----------
reconstruct = @(w_lim) ...
   real(fftshift(ifft(ifftshift(Xw .* (abs(w) <= w_lim))))) / dt;

x_rec_8 = reconstruct(8);
x_rec_80 = reconstruct(80);

% ----------- Plotting -----------
figure;

% A) Time signal
subplot(5,1,1);
plot(t, x, 'LineWidth', 1.5);
title('Time: x(t)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
% B) Magnitude Spectrum
subplot(5,1,2);
plot(w, magX, 'LineWidth', 1.5);
title('Magnitude Spectrum');
xlabel('Angular frequency (rad/s)'); ylabel('|X(j\omega)|');
grid on;

% C) Phase Spectrum
subplot(5,1,3);
plot(w, phaseX, 'LineWidth', 1.5);
title('Phase Spectrum');
xlabel('Angular frequency (rad/s)'); ylabel('Phase (rad)');
grid on;

% D) Reconstruction (-8 to 8)
subplot(5,1,4);
plot(t, x_rec_8, 'LineWidth', 1.5);
title('Band-limited reconstruction (±8 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;

% E) Reconstruction (-80 to 80)
subplot(5,1,5);
plot(t, x_rec_80, 'LineWidth', 1.5);
title('Band-limited reconstruction (±80 rad/s)');
xlabel('Time (s)'); ylabel('Amplitude');
grid on;
