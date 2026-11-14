close all; clear; clc

% Let x_1 = x(t), x_2 = x'(t)
dx1dt = @(x2) x2;
dx2dt = @(x1, x2) 1000*(1-x1.^2).*x2 - x1;

dzdt = @(t, z) [dx1dt(z(2)); dx2dt(z(1), z(2))];

[t_ode45, z] = ode45(dzdt, [0, 3000], [2, 0]);

plot(t_ode45, z(:, 1), 'ko')

figure
[t_ode23s, z] = ode23s(dzdt, [0, 3000], [2, 0]);
plot(t_ode23s, z(:, 1), 'ko-')