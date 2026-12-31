clear; clc; close all;
zeta_values = [0, 0.3, 0.6, 0.8, 1.2, 5, 10];
wn_values = [1, 2, 5];
t = 0:0.01:10;
figure;
for i = 1:length(wn_values)
    wn = wn_values(i);
    subplot(3, 1, i);
    hold on;
    for j = 1:length(zeta_values)
        zeta = zeta_values(j);
        num = [wn^2];
        den = [1, 2*zeta*wn, wn^2];
        sys = tf(num, den);
        [y, t_out] = step(sys, t);
        plot(t_out, y, 'LineWidth', 1.2);
    end
    title(['Step Response for \omega_n = ', num2str(wn)]);
    xlabel('Time (sec)');
    ylabel('c(t)');
    legend(arrayfun(@(z) sprintf('zeta = %.1f',z), zeta_values, 'UniformOutput',false), 'Location','bestoutside');
    grid on;
    hold off;
end
