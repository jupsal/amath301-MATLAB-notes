close all; clear; clc;

% Load and clean the data, done together in class
data = readtable("plutonium.csv");
data = rmmissing(data);
t = data.Time_years_;
P = data.MassOfPlutonium_Kg_;

fig = figure();
plot(t, P, 'marker', 'o', 'markersize', 14, 'displayname', 'data', 'linewidth', 3)
xlabel("Time (years)")
ylabel("Mass of Plutonium (Kg)")
title("Plutonium decay")
legend()
set(gca, 'fontsize', 20)
hold on


%% Task 1 – create and plot cubic-spline interpolant
spline = @(time) interp1(t, P, time, 'spline');
% We want to plot on fine grid
time_fine = linspace(t(1), t(end), 1000);
plot(time_fine, spline(time_fine), 'linewidth', 3)

%% Task 2 – linear regression
p1 = polyfit(t, P, 1);
plot(time_fine, polyval(p1, time_fine), 'linewidth', 3)o


%% Task 3 – Discuss


%% Task 4 – extrapolation
% Make a new figure
fig2 = figure();
xlabel("Time (years)")
ylabel("Mass of Plutonium (Kg)")
title("Plutonium decay")


%% Task 5 – Discuss


%% Task 6 – display coefficients of best fit line and discuss


%% (OPTIONAL) Task 7 - approximate time at which plutonium mass = 0
