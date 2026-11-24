close all; clear; clc;

data = readtable('Spectroscopy.csv');

wavelength = data.Wavelength;
intensity = data.Intensity;

%% Task 1 - plot
fig = figure();
plot(wavelength, intensity, 'marker', 'o', 'linestyle', 'None', 'linewidth', 4)
xlabel("Wavelength (nm)")
ylabel("Intensity (normalized)")
title("H-alpha Spectral Line")
hold on 

%% Task 2 - discuss
%{
We only need to change the Gauss function and the initial guess for
fminsearch. Everything else is setup to work already!
%}


%% Task 3 - create candidate function
function yhat = gauss_model(x, params)
    % inputs:
    %   - x = independent (input) variables
    %   - params is an array of parameters, we need to unpack
    %        A = params(1)
    %        mu = params(2)
    %        sigma = params(3)
    % output:
    %   - yhat = the model's prediction of y at the given x
    
    % Unpack the array of "params"
    A = params(1);   %  
    mu = params(2);   %
    sigma = params(3);
    
    yhat = A*exp(-(x-mu).^2 / (2*sigma.^2)); % yhat indicates "prediction"
end

%% Task 3 - find best fit model

% MSE function stays exactly the same!
function E = MSE(y, yhat)
    % Inputs:
    %   - y = observed data, the values we are trying to predict. 
    %   - yhat = model predictions for y
    % Output:
    %   - E = the MSE loss
    
    N = length(y); % how many data points
    E = 1/N * sum( (yhat - y).^2 ); % MSE formula
end

% Minimize
loss = @(params) MSE(gauss_model(wavelength, params), intensity);
my_best_params = fminsearch(loss, [1, 655, 3])

%% Task 5 - create a function
my_best_gauss = @(x) gauss_model(x, my_best_params);

% Plot
x_plot = linspace(wavelength(1), wavelength(end), 1000);
plot(x_plot, my_best_gauss(x_plot), 'linewidth', 3)
set(gca, 'fontsize', 24)
