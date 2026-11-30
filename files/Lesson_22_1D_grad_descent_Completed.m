close all; clear; clc
%% Task 1: Define f and fp as anonymous functions
f  = @(x) sin(x) + 0.1*x.^2;
fp = @(x) cos(x) + 0.2*x;

%% Task 2: Plot f(x) on [-10, 10]
x_plot = linspace(-10, 10, 500);
figure;
plot(x_plot, f(x_plot), 'Linewidth', 3);
hold on;
xlabel('x');
ylabel('f(x)');
title('$f(x) = \sin(x) + 0.1x^2$', 'Interpreter', 'latex');
yline(0, 'Color', [0.5 0.5 0.5], 'LineWidth', 0.5);

%% Task 3: One step
x0 = -5;
h = 0.1;
x1 = x0 - h*fp(x0);
disp(x1);

%% Task 4: Full gradient descent loop
x = x0;
h = 0.1;
tol = 1e-6;
max_iters = 10000;

for k = 1:max_iters
    x = x - h*fp(x);
    if abs(fp(x)) < tol
        x_min = x;
        break;
    end
end

disp("Converged to x = " + x + " in " + k + " iterations")
disp("f(x_min) = " + f(x_min));

%% Task 5: Plot the x_min on the figure
plot(x_min, f(x_min), 'Color', 'r', 'Marker', 'o', 'LineStyle', 'none', ...
    'LineWidth', 14);

%% Task 6: Try a different starting point
x = 7.5;
for k = 1:max_iters
    x = x - h*fp(x);
    if abs(fp(x)) < tol
        x_min2 = x;
        break;
    end
end

disp("Converged to x = " + x + " in " + k + " iterations");
disp("f(x_min2) = " + f(x_min2));

%% Task 7: Plot the x_min2 on the figure
plot(x_min2, f(x_min2), 'Color', 'r', 'Marker', 'o', 'LineStyle', 'none', ...
        'LineWidth', 14);

%% Task 8 (OPTIONAL): Experiment with step sizes
for h = [0.01, 0.5, 2.0]
    x = -1.5;
    for k = 1:max_iters
        x = x - h*fp(x);
        if abs(fp(x)) < tol
            disp("Using h = " + h + ", minimum found at x = "+x)
            break;
        end
        if k == max_iters
            disp("No minimum found using h = " + h);
        end
    end
end
