close all; clear; clc;

%% Part 1 - plot f(x,y) = (x-2)^2 + (y+1)^2 + 5*sin(x)*sin(y) + 100
% First setup the grid for x and y
x = linspace(-2, 6.5, 60);
y = linspace(-4, 4.5, 50);

% Create a mesh grid
[X_grid, Y_grid] = meshgrid(x,y);

% Create our function
f = @(x, y) (x-2).^2 + (y+1).^2 + 5*sin(x).*sin(y) + 100;
surf_fig = figure();

% Evaluate the function on the grid and plot
Z = f(X_grid, Y_grid); % Evaluate f(x,y) on the grid
surf(X_grid, Y_grid, Z); % Create surface plot
colormap("hsv"); % Change the colormap. This changes the colors used to indicate "big" and "small"
xlabel("x")
ylabel("y")
zlabel("f(x,y)")
title("Surface plot of f(x,y)")
colorbar % Creates a colorbar, showing how colors map to specific heights
alpha(0.8); % alpha determines the transparency of the surface

% Create contour plot
cont_fig = figure();
contour(X_grid, Y_grid, Z, 30); % 30 means 30 levels: 30 contour lines
colormap("hsv")
xlabel("x")
ylabel("y")
title("Contour plot of f(x,y)")
colorbar
hold on

%% Gradient descent
% Initialization
p0 = [3, 4];
p = p0; % We will update p in the loop
h = 0.01;
tol = 1e-6;

function g = grad(p)
    % This function implements the gradient function.
    x = p(1); 
    y = p(2);

    g = [2*(x-2) + 5*cos(x).*sin(y), 2*(y+1) + 5*sin(x).*cos(y)];
end

% Gradient descent below
for k = 1:1000 % Do 1000 iterations
    p = p - h*grad(p); % GD update step
    % We need to use the gradient for the stopping condition
    if norm(grad(p)) < tol
        disp("Minimum found in " + k + " iterations")
        disp("Minimum at ")
        disp(p)
        min_p = p;
        break
    end
end
    
%% Repeat above, plotting p_k at each iteration
p0 = [3, 4];
p = p0;
h = 0.01;
tol = 1e-8;
% Plot the initial guess
plot(p0(1), p0(2), 'ro');
% Gradient descent below
for k=1:1000 % Do 1000 iterations
    p = p - h*grad(p);
    plot(p(1), p(2), 'ro')  
    % We need to use the gradient for the stopping condition
    if norm(grad(p)) < tol
        min_p = p
        break
    end
end


%% Part 2 – Gradient descent for MSE function
% Start with the data
year = [2018, 2019, 2020, 2021, 2022, 2023, 2024];
X = year - 2018; % Years from 2018
salary = [710000, 786140, 796400, 859700, 882100, 912500, 961900]; % Ana Mari Cauce's salary

% We'll plot MSE as a function of step
MSE_fig = figure();

% Gradient descent
p0 = [0, 600000]; % Initial guess, m = 0, b = 600,000
p = p0; % We will update p in the loop
h = 0.05; % small step size
tol = 1e-6; % tolerance

% Gradient descent below
for k = 1:1000 % Do 1000 iterations
    % Plot the current value of MSE
    semilogy(k, MSE(salary, lin_model(X, p)), 'ro');
    hold on

    % Update with gradient descent
    p = p - h*MSE_grad(p, X, salary); % GD update step

    % We need to use the gradient for the stopping condition
    if norm(MSE_grad(p, X, salary)) < tol
        disp("Minimum found in " + k + " iterations")
        disp("Minimum at ")
        disp(p)
        break
    end
end

xlabel("Iteration")
ylabel("MSE Loss")
title("MSE Loss as a function of iteration")
set(gca, 'fontsize', 24)

%% Part 2 functions defined for you
% We need to redefine the gradient. That's all that changes for GD
function g = MSE_grad(p, x_data, y_data)
    % p is an array representing p(1) = m, p(2) = b
    % x_data and y_data are the data we use for the loss function
    
    % Unpack p 
    m = p(1);
    b = p(2);
    
    N = length(x_data);

    % You don't need to understand these two steps below, they
    %   are the gradient calculation!
    m_derivative = 1/N * sum(2*x_data.*(m*x_data + b - y_data));
    b_derivative = 1/N * sum(2*(m*x_data + b - y_data));
    
    g = [m_derivative, b_derivative];
end


function yhat = lin_model(x, params)
    % inputs:
    %   - x = independent (input) variables
    %   - params is an array of parameters, we need to unpack
    %        m = params(1)
    %        b = params(2)
    % output:
    %   - yhat = the model's prediction of y at the given x

    % Unpack the array of "params"
    m = params(1);   % m = slope 
    b = params(2);   % b = y intercept

    yhat = m*x + b;% yhat indicates "prediction"
end

% MSE formula
function E = MSE(y, yhat)
    % Inputs:
    %   - y = observed data, the values we are trying to predict. 
    %   - yhat = model predictions for y
    % Output:
    %   - E = the MSE loss

    N = length(y); % how many data points
    E = 1/N * sum( (yhat - y).^2 ); % MSE formula
end