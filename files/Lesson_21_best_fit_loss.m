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
set(gca, 'fontsize', 24)

format bank % Formats outputs to dollars

%% Task 1 - calculate best fit coefficients

%% Task 2 - define candidate fit function
%{
function yhat = lin_model(x, params)
    % inputs:
    %   - x = independent (input) variables
    %   - params is an array of parameters, we need to unpack
    %        m = params(1)
    %        b = params(2)
    % output:
    %   - yhat = the model's prediction of y at the given x

    % Unpack the array of "params"
   
end
%}

%% Task 3 - define the MSE formula
%{
function E = MSE(y, yhat)
    % Inputs:
    %   - y = observed data, the values we are trying to predict. 
    %   - yhat = model predictions for y
    % Output:
    %   - E = the MSE loss


end
%}
%% Task 4 - test MSE formula with best-fit coefficients

%% Task 5 - Minimize


%% Task 6 - create a function
