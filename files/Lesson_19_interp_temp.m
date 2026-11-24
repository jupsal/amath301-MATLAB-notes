close all; clear; clc;

% The data is below
hour = [0, 3, 6, 9, 12, 15, 18, 21, 24];
temp  = [15.2, 13.8, 13.1, 16.4, 21.3, 24.1, 22.7, 18.9, 15.2];

%% Task 1 - Create the figure and plot the data
fig = figure();
plot(hour, temp, 'marker', 'o', 'DisplayName','Temp data', 'linewidth', 3)
xlabel("Hours after midnight")
ylabel("Temperature (Celsius)")
title("Temperature vs. hour of day")
legend()
set(gca, 'fontsize', 24) % Make all fonts size 24
hold on

% Discussion:


%% Task 2 – interp1 prediction at t=5

%disp("Linear interpolation says that temp(5) = " + lin_5);

%% Task 3 – cubic spline prediction at t=5

%disp("Cubic splines says that temp(5) = " + cube_5);

%% Task 4 – linear and cubic interpolant predictions at t=26


%% Task 5 - Plot the cubic splines


%% Task 6 – turn the cubic spline interpolant into a function
% The goal is that we create a function "spline = @(t) ..." that can input
% any t value and give the cubic-spline interpolant.
% If you are struggling to see how this works, keep changing the code above
% from hour 6 to hour 6.4, 6.6, 9, 10.1, etc. That is the part that's
% changing: how can you turn that into a function?

% cubic spline prediction at t=6


% Create the function


% Plot it to verify


%% Task 7 – find the times at which the temperature is 20 degrees Celsius
% Use fzero


% Put these on the plot


%% Task 8 – Newton's law of cooling


%% %%%%%%%%%%%%%%%%% Optional tasks below %%%%%%%%%%%%%%%%%%%%%%%%
%% Task 9 – average daily temperature

%% Task 10 – plot the derivative of the data in two ways



%% Task 11
% Create and plot regression lines / curves
