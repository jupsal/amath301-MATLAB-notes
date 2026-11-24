close all; clear; clc;

% Create the data
speed = [10,  15,  30,  35,  40,  45,  50, 60,  65,  70, 75,  80,  90,  ...
         95, 100];
stopping_dist = [ 6.2,  9.4 ,  40.9,  75.4, 111.1, 131.4, 151.7, 218.8, ...
                226.7, 314.7, 331.6, 438.1, 487.9, 600.2, 669.6];


% Plot the data
fig = figure();
plot(speed, stopping_dist, 'marker', 'o', 'linestyle', 'None', 'displayname', ...
            'Data', 'markersize', 12)
xlabel("Speed (mph)")
ylabel("Stopping Distance (ft)")
title("Stopping distance vs. speed")
legend()
set(gca, 'fontsize', 24)
hold on

%% Task 1: create the degree-1 fit and evaluate it using polyval

%% Task 2: Discuss


%% Task 3: Degree-2 fit

%% Task 4: Discuss



%% Task 5: Calculate MSE 


%% Task 5: Optional task
% Plot the data anew
