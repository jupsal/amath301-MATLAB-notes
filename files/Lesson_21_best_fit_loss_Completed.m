close all; clear; clc;

year = [2018, 2019, 2020, 2021, 2022, 2023, 2024];
X = year - 2018; % Years from 2018
salary = [710000, 786140, 796400, 859700, 882100, 912500, 961900]; % Ana Mari Cauce's salary

% Plot the data
fig = figure();
plot(X, salary, 'marker', 'o', 'linestyle', 'None', 'linewidth', 4)
xlabel("Years from 2018")
ylabel("Salary ($)")
title("Ana Mari Cauce's Salary")
hold on 
format bank % Formats outputs to dollars

%% Task 1 - calculate best fit coefficients
best = polyfit(X, salary, 1)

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
    m = params(1);   % m = slope 
    b = params(2);   % b = y intercept

    yhat = m*x + b;% yhat indicates "prediction"
end

%% Task 3 - define the MSE formula
function E = MSE(y, yhat)
    % Inputs:
    %   - y = observed data, the values we are trying to predict. 
    %   - yhat = model predictions for y
    % Output:
    %   - E = the MSE loss

    N = length(y); % how many data points
    E = 1/N * sum( (yhat - y).^2 ); % MSE formula
end

%% Task 4 - test MSE formula with best-fit coefficients
error_best = MSE(salary, lin_model(X, best)); % y = salary = known, lin_model(X, best) is prediction 

%% Task 5 - Minimize
loss = @(params) MSE(lin_model(X, params), salary);
my_best_params = fminsearch(loss, [0, 100])

%% Task 6 - create a function
my_best = @(x) lin_model(x, my_best_params);

% Plot
x_plot = linspace(X(1), X(end), 1000);
plot(x_plot, my_best(x_plot), 'linewidth', 3)
set(gca, 'fontsize', 24)