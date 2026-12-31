% Q2: Analysis of H(s) = (s+W) / [(s+A)^2 + W^2]
% H(s) = (s+9) / [(s+8)^2 + 81]
%
% Partial Fraction Decomposition:
%   H(s) = (s+9)/[(s+8)^2+81]
%        = (s+8)/[(s+8)^2+9^2] + (1/9)*[9/((s+8)^2+9^2)]
%
% Inverse Laplace (causal):
%   h(t) = e^(-8t)*cos(9t)*u(t) + (1/9)*e^(-8t)*sin(9t)*u(t)
%        = e^(-8t)*[cos(9t) + (1/9)*sin(9t)] * u(t)
%
% Poles: s = -8+9j, -8-9j (Re = -8 < 0)
% Zero: s = -9
%
% ROC Discussion:
%   (B) Causal:           ROC is Re(s) > -8 (right of rightmost pole)
%   (C) Stable:           ROC must include jw-axis => Re(s) > -8 (same, since
%               Re(poles)=-8<0)
%   (D) Causal & Stable: Intersection of above => Re(s) > -8 (same)
%   All three give identical h(t) since poles lie in the left half-plane.
%
% Layout: 4 rows x 2 columns
%   Row 1: (A) Pole-Zero plot | System summary text
%   Row 2: (B) Causal ROC       | Causal h(t)
%   Row 3: (C) Stable ROC       | Stable h(t)
%   Row 4: (D) Causal+Stable ROC | Causal+Stable h(t)

clear; clc; close all;
A_val = 8; W = 9;

% Poles and zero
poles = [-A_val+1j*W; -A_val-1j*W];    % -8±9j
zero_pt = -W;                            % -9

% h(t) for all cases (same since poles Re<0)
t_vals = linspace(-1, 3, 3000);
h_t = exp(-A_val*t_vals) .* (cos(W*t_vals) + (1/W)*sin(W*t_vals)) .* (t_vals >= 0);

sig0 = -A_val;   % ROC boundary = -8
figure('Name','Q2: H(s) Analysis','NumberTitle','off','Position',[80 40 1050 1000]);

% ROW 1 — (A) Pole-Zero Plot   |   System Summary

subplot(4,2,1);
hold on;
plot(real(poles), imag(poles), 'rx','MarkerSize',14,'LineWidth',2.5);
plot(real(zero_pt),imag(zero_pt),'bo','MarkerSize',12,'LineWidth',2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xlim([-15 5]); ylim([-13 13]);
xlabel('\sigma'); ylabel('j\omega');
title('(A) Pole-Zero Plot of H(s)');
text(real(poles(1))+0.3, imag(poles(1))+1.0, 'p=-8+9j','Color','r','FontSize',8);
text(real(poles(2))+0.3, imag(poles(2))-1.5, 'p=-8-9j','Color','r','FontSize',8);
text(zero_pt+0.3, 0.9, 'z=-9','Color','b','FontSize',8);
legend('Poles','Zero','Location','northeast');
grid on; box on;

subplot(4,2,2);
axis off;
annotation_str = {
    'H(s) = (s+9) / [(s+8)^2 + 81]', ...
    '', ...
    'Poles : -8 + 9j, -8 - 9j', ...
    'Zero : -9', ...
    '', ...
    'h(t) = e^{-8t}[cos(9t) + (1/9)sin(9t)]u(t)', ...
    '', ...
    'ROC (all cases) : Re(s) > -8'
};
text(0.05, 0.55, annotation_str, 'FontSize', 10, ...
    'VerticalAlignment','middle','Units','normalized');
title('System Summary');

% ROW 2 — (B) Causal: ROC = Re(s) > -8
subplot(4,2,3);
hold on;
fill([sig0 5 5 sig0],[-13 -13 13 13],[0.8 1 0.8],'FaceAlpha',0.4,'EdgeColor','none');
xline(sig0,'r--','LineWidth',1.5);
plot(real(poles),imag(poles),'rx','MarkerSize',14,'LineWidth',2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xlim([-15 5]); ylim([-13 13]);
xlabel('\sigma'); ylabel('j\omega');
title('(B) ROC — Causal [Re(s) > -8]');
text(-6.8, 10,'ROC','Color',[0 0.5 0],'FontSize',11,'FontWeight','bold');
legend('ROC Region','ROC Boundary','Poles','Location','northeast');
grid on; box on;

subplot(4,2,4);
plot(t_vals, h_t, 'b', 'LineWidth', 2);
xlabel('t (s)'); ylabel('h(t)');
title('(B) Impulse Response h(t) — Causal');
xline(0,'k--','LineWidth',0.8);
grid on;

% ROW 3 — (C) Stable: ROC must include j-omega axis
%               Since Re(poles)=-8<0, ROC = Re(s)>-8 (same)
subplot(4,2,5);
hold on;
fill([sig0 5 5 sig0],[-13 -13 13 13],[0.8 0.85 1],'FaceAlpha',0.4,'EdgeColor','none');
xline(sig0,'r--','LineWidth',1.5);
plot(real(poles),imag(poles),'rx','MarkerSize',14,'LineWidth',2.5);
% Highlight j-omega axis to show it lies inside the ROC
plot([0 0],[-13 13],'g-','LineWidth',2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xlim([-15 5]); ylim([-13 13]);
xlabel('\sigma'); ylabel('j\omega');
title('(C) ROC — Stable [Re(s) > -8, j\omega inside ROC]');
text(-13, 10,'ROC','Color',[0 0 0.6],'FontSize',11,'FontWeight','bold');
legend('ROC Region','ROC Boundary','Poles','j\omega axis','Location','northeast');
grid on; box on;

subplot(4,2,6);
plot(t_vals, h_t, 'b', 'LineWidth', 2);
xlabel('t (s)'); ylabel('h(t)');
title('(C) Impulse Response h(t) — Stable');
xline(0,'k--','LineWidth',0.8);
grid on;

% ROW 4 — (D) Causal & Stable: ROC = Re(s) > -8 (same)

subplot(4,2,7);
hold on;
fill([sig0 5 5 sig0],[-13 -13 13 13],[1 1 0.75],'FaceAlpha',0.4,'EdgeColor','none');
xline(sig0,'r--','LineWidth',1.5);
plot(real(poles),imag(poles),'rx','MarkerSize',14,'LineWidth',2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xlim([-15 5]); ylim([-13 13]);
xlabel('\sigma'); ylabel('j\omega');
title('(D) ROC — Causal & Stable [Re(s) > -8]');
text(-13, 10,'ROC','Color',[0.5 0.4 0],'FontSize',11,'FontWeight','bold');
legend('ROC Region','ROC Boundary','Poles','Location','northeast');
grid on; box on;

subplot(4,2,8);
plot(t_vals, h_t, 'b', 'LineWidth', 2);
xlabel('t (s)'); ylabel('h(t)');
title('(D) Impulse Response h(t) — Causal & Stable');
xline(0,'k--','LineWidth',0.8);
grid on;

sgtitle('Q2: H(s) = (s+9)/[(s+8)^2+81] | A=8, W=9', ...
        'FontSize', 13, 'FontWeight', 'bold');

% Console summary
fprintf('=== Q2 Summary ===\n');
fprintf('H(s) = (s+9)/[(s+8)^2+81]\n');
fprintf('Poles: -8+9j, -8-9j\n');
fprintf('Zero: -9\n');
fprintf('h(t) = e^{-8t}*[cos(9t) + (1/9)*sin(9t)]*u(t) [same for B, C, D]\n');
fprintf('ROC = Re(s) > -8 [same for all three cases]\n');
fprintf('Reason: poles have Re=-8 < 0, so causal system is also stable.\n');
