close all; clear; clc;

% Load and clean the data, done for you
data = readtable("plutonium.csv");
data = rmmissing(data);
t = data.Time_years_;
P = data.MassOfPlutonium_Kg_;

fig = figure();
plot(t, P, 'marker', 'o', 'markersize', 14, 'displayname', 'data')
xlabel("Time (years)")
ylabel("Mass of Plutonium (Kg)")
title("Plutonium decay")
legend()
set(gca, 'fontsize', 20)
hold on

%% Task 1 – create and plot cubic-spline interpolant
t_plot = linspace(t(1), t(end), 1000); % Fine grid for plotting
plot(t_plot, interp1(t, P, t_plot, 'spline'), 'linewidth', 3, ...
    'displayname', 'spline')

%% Task 2 – linear regression
p1 = polyfit(t, P, 1); % calculate the coefficients of line of best fit
p1_predicted = polyval(p1, t_plot); % Evaluate the polynomial on the t_plot array
plot(t_plot, p1_predicted, 'linewidth', 4, 'displayname', 'linear regression')

%% Task 3 – Discuss
%{
The polynomial interpolant ~wiggles~ a lot because it must go 
through each and every data point. This means that it *learns* 
the noise. 
The regression line does not care too much about the noise since
it is doing some averaging. 

In general, if there is noise/errors, regression is a better 
choice than interpolating polynomials. If the data is clean/trustworthy,
an interpolating polynomial may represent the data better.

%}

%% Task 4 – extrapolation
% Make a new figure
fig2 = figure();
xlabel("Time (years)")
ylabel("Mass of Plutonium (Kg)")
title("Plutonium decay")
plot(t, P, 'marker', 'o', 'linestyle', 'None', 'displayname', 'Data')
hold on
% Cubic spline and best fit below!
t_fine2 = linspace(t(1), 45, 1000);
plot(t_fine2, interp1(t, P, t_fine2, 'spline'), 'displayname', ...
    'Cubic Spline', 'linewidth', 3)
plot(t_fine2, polyval(p1, t_fine2), 'displayname', 'Line of best fit', ...
        'linewidth', 3)
legend()


%% Task 5 – Discuss
%{
For 40<t<=45, we are doing *extrapolation*. We can see from the 
plot that the spline interpolant is terrible for extrapolation.
Interpolating polynomials are *not* meant for extrapolation.
The regression line *is* meant for extrapolation, and it does
a good job of predicting the expected constantly decaying trend.
%}

%% Task 6 – display coefficients of best fit line and discuss
disp("The coefficients of the best fite line are:")
disp("Slope, m = " + p1(1))
disp("Y-intercept, b = " + p1(2))
%{
The slope is approximately -0.003. This is the *average* decay rate
we would find if we calculated the derivative and took the average
of all of the derivatives found. 
A small negative slope means that the mass is decreasing a small
amount (0.003 Kg) every year.

The y-intercept of b=100.004 means that the mass was approximately 100 at
time 0.
%}

%% (OPTIONAL) Task 7 - approximate time at which plutonium mass = 0
% We need to start by making a function for fzero
regression_line = @(t) polyval(p1, t);
% Now use fzero
time_0 = fzero(regression_line, 50000)