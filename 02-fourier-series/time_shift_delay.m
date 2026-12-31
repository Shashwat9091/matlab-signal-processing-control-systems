% time shift delay
clear; clc; close all;
figure;
time_start = -6;
time_end = 6;
time_step = 0.01;
time_vector = time_start : time_step : time_end;
fundamental_period = 4;
fundamental_freq = (2 * pi) / fundamental_period;
time_shift_val = 4;
shifted_signal = double(mod((time_vector - time_shift_val) + 1, fundamental_period) < 2);
subplot(5, 1, 1);
plot(time_vector, shifted_signal, 'LineWidth', 1.5);
ylim([-0.2 1.2]);
xlim([time_start time_end]);
grid on;
title('Time: x_1(t)');
xlabel('Time (s)');
ylabel('Amplitude');
k_harmonics = -50 : 50;
num_harmonics = length(k_harmonics);
fourier_coefficients = zeros(1, num_harmonics);
for index = 1 : num_harmonics
    k_current = k_harmonics(index);
    if k_current == 0
        original_coeff = 0.5;
    else
        original_coeff = sin(k_current * pi / 2) / (k_current * pi);
    end
    phase_shift_multiplier = exp(-1j * k_current * fundamental_freq * time_shift_val);
    fourier_coefficients(index) = original_coeff * phase_shift_multiplier;
end
fourier_coefficients(abs(fourier_coefficients) < 1e-12) = 0;
magnitude_spectrum = abs(fourier_coefficients);
phase_spectrum = angle(fourier_coefficients);
% Phase at zero magnitude is undefined; omit those markers.
phase_spectrum(magnitude_spectrum == 0) = NaN;
subplot(5, 1, 2);
stem(k_harmonics, magnitude_spectrum, 'filled', 'LineWidth', 1.5);
xlim([-50 50]);
grid on;
title('Magnitude Spectrum');
xlabel('Harmonic index k');
subplot(5, 1, 3);
stem(k_harmonics, phase_spectrum, 'filled', 'LineWidth', 1.5);
ylim([-4 4]);
xlim([-50 50]);
grid on;
title('Phase Spectrum');
xlabel('Harmonic index k');
ylabel('Phase (rad)');
reconstructed_signal_8 = zeros(1, length(time_vector));
for k_val = -8 : 8
    if k_val == 0
        original_coeff = 0.5;
    else
        original_coeff = sin(k_val * pi / 2) / (k_val * pi);
    end
    coeff_a = original_coeff * exp(-1j * k_val * fundamental_freq * time_shift_val);
    harmonic_component = coeff_a * exp(1j * k_val * fundamental_freq * time_vector);
    reconstructed_signal_8 = reconstructed_signal_8 + harmonic_component;
end
subplot(5, 1, 4);
plot(time_vector, real(reconstructed_signal_8), 'LineWidth', 1.5);
ylim([-0.2 1.2]);
xlim([time_start time_end]);
grid on;
title('FS Synthesis (\pm8)');
xlabel('Time (s)');
ylabel('Amplitude');
reconstructed_signal_50 = zeros(1, length(time_vector));
for k_val = -50 : 50
    if k_val == 0
        original_coeff = 0.5;
    else
        original_coeff = sin(k_val * pi / 2) / (k_val * pi);
    end
    coeff_a = original_coeff * exp(-1j * k_val * fundamental_freq * time_shift_val);
    harmonic_component = coeff_a * exp(1j * k_val * fundamental_freq * time_vector);
    reconstructed_signal_50 = reconstructed_signal_50 + harmonic_component;
end
subplot(5, 1, 5);
plot(time_vector, real(reconstructed_signal_50), 'LineWidth', 1.5);
ylim([-0.2 1.2]);
xlim([time_start time_end]);
grid on;
title('FS Synthesis (\pm50)');
xlabel('Time (s)');
ylabel('Amplitude');
