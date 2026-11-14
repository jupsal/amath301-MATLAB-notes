close all; clear; clc

% Define constants
m=5; k=0.5; beta=0.08; d=3;

% Differential equations
dxdt = @(v) v;
dvdt = @(x, v) -k/m*x - beta/m*v;

% Package
f = @(t, z) [dxdt(z(2)); dvdt(z(1), z(2))]; % z = (x, v); f = (dxdt, dvdt)

% Define IC
IC = [d, 0];

% Define tspan
tspan = [0, 200];

% Solve with ode45
[t, z] = ode45(f, tspan, IC);

% Plot x(t)
figure
plot(t, z(:, 1), 'linewidth', 3)
xlabel('Time, $t$', 'FontSize', 16, 'Interpreter', 'Latex')
ylabel('Position, $x(t)$', 'FontSize', 16, 'Interpreter', 'Latex')
title('Spring mass damper', 'Fontsize', 18)