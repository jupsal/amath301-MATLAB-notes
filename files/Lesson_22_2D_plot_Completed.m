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


%% Part 2 - plot loss function
% Load the data
year = [2018, 2019, 2020, 2021, 2022, 2023, 2024];
X = year - 2018; % Years from 2018
salary = [710000, 786140, 796400, 859700, 882100, 912500, 961900]; % Ana Mari Cauce's salary

% We are going to create a new MSE function. This one is for plotting. We
% can't just plot the function as we wrote it because "sum" causes
% problems.

function E = MSE(m, b, x, y)
    % Inputs: 
    %   m = a meshgrid of slopes
    %   b = a meshgrid of y intercepts
    %   x = array of independent variables
    %   y = array of dependent variables

    N = length(x); % How much data we have
    
    % compute the sum in a loop
    E = 0;
    for k = 1:N % loop over each data point
        yhat = m.*x(k) + b; % we get a new prediction for each data point
        E = E + (yhat - y(k)).^2; % Add that residual to E
    end
    E = E/N; % divide by N for MSE
end

% Create figure
% Start with linspaces
m_plot = linspace(-40000, 120000, 100);
b_plot = linspace(500000, 1000000, 100);
% Grid it
[M_grid, B_grid] = meshgrid(m_plot, b_plot);
% Create a surfc plot
surfc(M_grid, B_grid, log(MSE(M_grid, B_grid, X, salary))); % log plot looks better!
figure
contourf(M_grid, B_grid, log(MSE(M_grid, B_grid, X, salary)));
colorbar

xlabel('m'); ylabel('b'); zlabel("E");

%{
%% Task 2 - define candidate fit function
function yhat = lin_model(x, params)
    % inputs:
    %   - x = independent (input) variables
    %   - params is an array of parameters, we need to unpack
    %        m = params(1)
    %        b = params(2)
    % output:
    %   - yhat = the model's prediction of y at the given x

    % Unpack the array of "params"
    m = params(1);
    b = params(2);

end

%% Task 3 - define the MSE formula
function E = MSE(y, yhat)
    % Inputs:
    %   - y = observed data, the values we are trying to predict. 
    %   - yhat = model predictions for y
    % Output:
    %   - E = the MSE loss

    N = length(y);
    E = 1/N * sum( (yhat - y).^2 );
end

%% Create plot?
M = linspace(-40000, 120000, 100);
B = linspace(500000, 1000000, 100);
[M_mesh, B_mesh] = meshgrid(M, B);

E_MSE = MSE(salary, lin_model(year, [M_mesh, B_mesh]));

figure
surf(M, B, E_MSE)

%}
%}