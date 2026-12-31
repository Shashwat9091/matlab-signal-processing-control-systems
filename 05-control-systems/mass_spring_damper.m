clear; clc; close all;
m = 1;
b = 3;
k = 2;
% Physical states are displacement and velocity.
A = [0 1; -k/m -b/m]; B = [0; 1/m]; C = [1 0]; D = 0;
sys_ss = ss(A,B,C,D);
x0 = [0.1; 0.05]; % initial displacement (m), velocity (m/s)
t = 0:0.01:10;
[y, t, x] = initial(sys_ss, x0, t);
figure;
plot(t, y, 'LineWidth', 1.5);
grid on;
title('Motion of Mass under Initial Conditions (A3)');
xlabel('Time (sec)');
ylabel('Displacement x(t) (m)');
