clear; clc; close all;
fig = uifigure('Name', 'Interactive System Response', 'Position', [100, 100, 800, 450]);
axStep = uiaxes(fig, 'Position', [50, 100, 320, 300]);
title(axStep, 'Step Response');
grid(axStep, 'on');
axBode = uiaxes(fig, 'Position', [430, 100, 320, 300]);
title(axBode, 'Bode Magnitude Plot');
grid(axBode, 'on');
lbl = uilabel(fig, 'Position', [350, 60, 200, 22], ...
'Text', 'Coefficient of s (c): 4.0', 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
sld = uislider(fig, 'Position', [200, 40, 400, 3]);
sld.Limits = [1 10];
sld.Value = 4;
updatePlots(sld.Value, axStep, axBode, lbl);
sld.ValueChangedFcn = @(src, event) updatePlots(event.Value, axStep, axBode, lbl);
function updatePlots(c, axStep, axBode, lbl)
lbl.Text = sprintf('Coefficient of s (c): %.1f', c);
sys = tf(25, [1, c, 25]);
[y, t] = step(sys, 4);
plot(axStep, t, y, 'b', 'LineWidth', 2);
title(axStep, sprintf('Step Response (\\zeta = %.2f)', c/10));
xlabel(axStep, 'Time (seconds)');
ylabel(axStep, 'Amplitude');
grid(axStep, 'on');
[mag, ~, w] = bode(sys, {1, 100});
magDB = 20*log10(squeeze(mag));
semilogx(axBode, w, magDB, 'r', 'LineWidth', 2);
title(axBode, sprintf('Bode Magnitude (\\zeta = %.2f)', c/10));
xlabel(axBode, 'Frequency (rad/s)');
ylabel(axBode, 'Magnitude (dB)');
grid(axBode, 'on');
end
