close all; clear; clc;

%% Part 1 - plot f(x,y) = (x-2)^2 + (y+1)^2 + 5*sin(x)*sin(y) + 100
% First setup the grid for x and y
x = linspace(-2, 6.5, 4);
y = linspace(-4, 4.5, 3);

% Create a mesh grid
[X_grid, Y_grid] = meshgrid(x,y);

% Create our function
f = @(x, y) (x-2).^2 + (y+1).^2 + 5*sin(x).*sin(y) + 100;
surf_fig = figure();

% Evaluate the function on the grid and plot
Z = f(X_grid, Y_grid); % Evaluate f(x,y) on the grid
surf(X_grid, Y_grid, Z); % Create surface plot

% Create contour plot
cont_fig = figure();
contour(X_grid, Y_grid, Z);


%% Part 2 - plot loss function
% Load the data
year = [2018, 2019, 2020, 2021, 2022, 2023, 2024];
X = year - 2018; % Years from 2018
salary = [710000, 786140, 796400, 859700, 882100, 912500, 961900]; % Ana Mari Cauce's salary

% Task 1: Setup grid
% Start with linspaces


% Grid it


% Task 2: Create MSE function.

% We are going to create a new MSE function. This one is for plotting. We
% can't just plot the function as we wrote it because "sum" causes
% problems.
%{
function E = MSE(m, b, x, y)
    % Inputs: 
    %   m = a meshgrid of slopes
    %   b = a meshgrid of y intercepts
    %   x = array of independent variables
    %   y = array of dependent variables

end
%}


% Create a surf plot
surf_fig2 = figure() 

% Create a contour plot
cont_plot2 = figure()
