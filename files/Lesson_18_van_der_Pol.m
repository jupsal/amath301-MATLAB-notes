close all; clear; clc

%% Convert the 2nd order ODE to a system of two first-order ODEs
% Let x_1 = x(t), x_2 = x'(t)

% Solve with ode45. Save output to [t, z] to make plotting below work.

% Uncomment below to plot
%{
figure
plot(t, z(:, 1), 'ko-', 'linewidth', 3)
xlabel('t', 'fontsize', 18)
ylabel('x(t)', 'fontsize', 18)
%} 
