% Q1: Laplace Transforms — All Parts A to E
% All subplots arranged in order A->E, each as 1 row x 2 columns

clear; clc; close all;

A_val = 8; W = 9; X = 12;
syms t s

%% PART A
% x(t) = A*e^(-W*t)*u(t) = 8*e^(-9t)*u(t)
% X(s) = 8/(s+9),   ROC: Re(s) > -9

x_t = A_val * exp(-W*t) * heaviside(t);
X_s = laplace(x_t, t, s);
fprintf('--- Part A ---\n');
disp('X(s) = '); pretty(X_s)

t_vals = linspace(-1, 2, 1000);
x_vals = A_val * exp(-W*t_vals) .* (t_vals >= 0);

figure('Name','Q1 - All Parts','NumberTitle','off','Position',[50 50 1100 1400]);

subplot(5,2,1);
plot(t_vals, x_vals, 'b', 'LineWidth', 2);
xlabel('t (s)'); ylabel('x(t)');
title('Part A: x(t) = 8e^{-9t}u(t)');
grid on; xlim([-1 2]); ylim([-0.5 9]);
subplot(5,2,2);
hold on;
fill([-9 5 5 -9], [-5 -5 5 5], [0.8 1 0.8], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
plot(-W, 0, 'rx', 'MarkerSize', 14, 'LineWidth', 2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xline(-W, 'r--', 'LineWidth', 1.2);
xlim([-15 5]); ylim([-5 5]);
xlabel('\sigma'); ylabel('j\omega');
title('Part A: Pole-Zero | ROC: Re(s) > -9');
text(-W+0.2, 0.5, 'p = -9', 'Color','r','FontSize',9);
legend('ROC','Pole','Location','northeast'); grid on; box on;

%% PART B
% x1(t) = e^(-X*t)*x(t) = 8*e^(-(W+X)*t)*u(t) = 8*e^(-21t)*u(t)
% X1(s) = 8/(s+21),   ROC: Re(s) > -21

x1_t = exp(-X*t) * A_val * exp(-W*t) * heaviside(t);
X1_s = laplace(x1_t, t, s);
fprintf('\n--- Part B ---\n');
disp('X1(s) = '); pretty(X1_s)

t_vals_b = linspace(-0.5, 1, 1000);
x1_vals = A_val * exp(-(W+X)*t_vals_b) .* (t_vals_b >= 0);
p_b = -(W+X);     % -21

subplot(5,2,3);
plot(t_vals_b, x1_vals, 'b', 'LineWidth', 2);
xlabel('t (s)'); ylabel('x_1(t)');
title('Part B: x_1(t) = 8e^{-21t}u(t)');
grid on;

subplot(5,2,4);
hold on;
fill([p_b 5 5 p_b], [-5 -5 5 5], [0.8 1 0.8], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
plot(p_b, 0, 'rx', 'MarkerSize', 14, 'LineWidth', 2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xline(p_b,'r--','LineWidth',1.2);
xlim([-30 5]); ylim([-5 5]);
xlabel('\sigma'); ylabel('j\omega');
title('Part B: Pole-Zero | ROC: Re(s) > -21');
text(p_b+0.3, 0.5, 'p = -21', 'Color','r','FontSize',9);
legend('ROC','Pole','Location','northeast'); grid on; box on;

%%   PART C
% x2(t) = cos(X*t)*x(t) = 8*e^(-9t)*cos(12t)*u(t)
% X2(s) = 8*(s+9)/[(s+9)^2+144]
% Poles: -9±12j,   Zero: -9,   ROC: Re(s) > -9

x2_t = A_val * exp(-W*t) * cos(X*t) * heaviside(t);
X2_s = laplace(x2_t, t, s);
fprintf('\n--- Part C ---\n');
disp('X2(s) = '); pretty(X2_s)

t_vals_c = linspace(-0.5, 2, 2000);
x2_vals = A_val * exp(-W*t_vals_c) .* cos(X*t_vals_c) .* (t_vals_c >= 0);
poles_c = [-W+1j*X; -W-1j*X];

subplot(5,2,5);
plot(t_vals_c, x2_vals, 'b', 'LineWidth', 2);
xlabel('t (s)'); ylabel('x_2(t)');
title('Part C: x_2(t) = 8e^{-9t}cos(12t)u(t)');
grid on;

subplot(5,2,6);
hold on;
fill([-W 5 5 -W], [-18 -18 18 18], [0.8 1 0.8], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
plot(real(poles_c), imag(poles_c), 'rx', 'MarkerSize', 14, 'LineWidth', 2.5);
plot(-W, 0, 'bo', 'MarkerSize', 12, 'LineWidth', 2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xline(-W,'r--','LineWidth',1.2);
xlim([-20 5]); ylim([-18 18]);
xlabel('\sigma'); ylabel('j\omega');
title('Part C: Pole-Zero | ROC: Re(s) > -9');
text(-W+0.3,   X+1,   'p=-9+12j','Color','r','FontSize',8);
text(-W+0.3, -X-2,    'p=-9-12j','Color','r','FontSize',8);
text(-W+0.3,   1.5,   'z=-9',    'Color','b','FontSize',8);
legend('ROC','Poles','Zero','Location','northeast'); grid on; box on;

%%   PART D
% x3(t) = -t*x(t) = -8t*e^(-9t)*u(t)
% X3(s) = -8/(s+9)^2   [using L{-t*f(t)} = d/ds F(s)]
% Double pole at s=-9,    ROC: Re(s) > -9

x3_t = -t * A_val * exp(-W*t) * heaviside(t);
X3_s = laplace(x3_t, t, s);
fprintf('\n--- Part D ---\n');
disp('X3(s) = '); pretty(X3_s)

t_vals_d = linspace(-0.5, 2, 2000);
x3_vals = -t_vals_d .* A_val .* exp(-W*t_vals_d) .* (t_vals_d >= 0);

subplot(5,2,7);
plot(t_vals_d, x3_vals, 'b', 'LineWidth', 2);
xlabel('t (s)'); ylabel('x_3(t)');
title('Part D: x_3(t) = -8te^{-9t}u(t)');
grid on;

subplot(5,2,8);
hold on;
fill([-W 5 5 -W], [-5 -5 5 5], [0.8 1 0.8], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
% Double pole — draw two slightly offset X marks
plot(-W, 0, 'rx', 'MarkerSize', 18, 'LineWidth', 2.5);
plot(-W, 0, 'rx', 'MarkerSize', 10, 'LineWidth', 2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xline(-W,'r--','LineWidth',1.2);
xlim([-15 5]); ylim([-5 5]);
xlabel('\sigma'); ylabel('j\omega');
title('Part D: Pole-Zero | ROC: Re(s) > -9');
text(-W+0.2, 0.6, 'p=-9 (order 2)', 'Color','r','FontSize',9);
legend('ROC','Double Pole','Location','northeast'); grid on; box on;

%% PART E
% x4(t) = x(t) + e^(-(W+X)*t)*sin(5t)*u(t)
%         = 8e^(-9t)*u(t) + e^(-21t)*sin(5t)*u(t)
% X4(s) = 8/(s+9) + 5/[(s+21)^2+25]
% Poles: -9, -21±5j     Zero: roots of 8s^2+341s+3773
% ROC: Re(s) > -9    (intersection)

x4_t = A_val*exp(-W*t)*heaviside(t) + exp(-(W+X)*t)*sin(5*t)*heaviside(t);
X4_s = laplace(x4_t, t, s);
fprintf('\n--- Part E ---\n');
disp('X4(s) = '); pretty(X4_s)

t_vals_e = linspace(-0.5, 2, 3000);
x4_vals = (A_val*exp(-W*t_vals_e) + exp(-(W+X)*t_vals_e).*sin(5*t_vals_e)) .* (t_vals_e >= 0);

poles_e   = [-9; -21+5j; -21-5j];
zeros_e   = roots([8, 341, 3773]);

subplot(5,2,9);
plot(t_vals_e, x4_vals, 'b', 'LineWidth', 2);
xlabel('t (s)'); ylabel('x_4(t)');
title('Part E: x_4(t) = 8e^{-9t}u(t) + e^{-21t}sin(5t)u(t)');
grid on;

subplot(5,2,10);
hold on;
fill([-9 5 5 -9], [-10 -10 10 10], [0.8 1 0.8], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
plot(real(poles_e), imag(poles_e), 'rx', 'MarkerSize', 14, 'LineWidth', 2.5);
plot(real(zeros_e), imag(zeros_e), 'bo', 'MarkerSize', 12, 'LineWidth', 2.5);
xline(0,'k--','LineWidth',0.8); yline(0,'k--','LineWidth',0.8);
xline(-9,'r--','LineWidth',1.2);
xlim([-30 5]); ylim([-10 10]);
xlabel('\sigma'); ylabel('j\omega');
title('Part E: Pole-Zero | ROC: Re(s) > -9');
text(-9+0.3,   0.7,   'p=-9',    'Color','r','FontSize',8);
text(-21+0.3, 5+0.5,'p=-21+5j', 'Color','r','FontSize',8);
text(-21+0.3,-5-1,    'p=-21-5j', 'Color','r','FontSize',8);
legend('ROC','Poles','Zeros','Location','northeast'); grid on; box on;

sgtitle('Q1: Laplace Transforms (A=8, W=9, X=12)','FontSize',14,'FontWeight','bold');
