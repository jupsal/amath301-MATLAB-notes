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
hold on

% Discussion:
%   The derivative is not defined at any of the data points.
%   In particular, it doesn't make sense for the temperature to change
%   from decreasing to increasing rapidly at t=6.
%   The linear interpolant doesn't make sense here.

%% Task 2 – interp1 prediction at t=5
lin_5 = interp1(hour, temp, 5);
disp("Linear interpolation says that temp(5) = " + lin_5);

%% Task 3 – cubic spline prediction at t=5
cube_5 = interp1(hour, temp, 5, 'spline');
disp("Cubic splines says that temp(5) = " + cube_5);

%% Task 4 – linear and cubic interpolant predictions at t=26
disp("Linear interpolant says that temp(26) = " + interp1(hour, temp, 26))
disp("Cubic spline interpolant says temp(26) = " + interp1(hour, temp, 26, 'spline'))

%% Task 5 - Plot the cubic splines
t_plot = linspace(0, 24, 100); % First define the array for plotting
plot(t_plot, interp1(hour, temp, t_plot, 'spline'), 'displayname', ...
        'Cubic Spline', 'linewidth', 3)
legend()
set(gca, 'fontsize', 24)


%% Task 6 – turn the cubic spline interpolant into a function
% The goal is that we create a function "spline = @(t) ..." that can input
% any t value and give the cubic-spline interpolant.
% If you are struggling to see how this works, keep changing the code above
% from hour 6 to hour 6.4, 6.6, 9, 10.1, etc. That is the part that's
% changing: how can you turn that into a function?

% cubic spline prediction at t=6
cube_6 = interp1(hour, temp, 6, 'spline');
disp("Cubic splines says that temp(6) = " + cube_6);
% note that this matches the data exactly! That's what an interpolant does.

% Create the function
spline = @(t) interp1(hour, temp, t, 'spline');

% Plot it to verify
plot(t_plot, spline(t_plot), 'k--', 'linewidth', 2, 'displayname', ...
                    'Cubic Spline Function')
% It matches up exactly to the other plot from task 5.

%% Task 7 – find the times at which the temperature is 20 degrees Celsius
% Use fzero
t_1 = fzero(@(t) spline(t) - 20, 10);
t_2 = fzero(@(t) spline(t) - 20, 21);
% ^ Notice that I define the root-finding problem in line above. This is
% one of the great advantages of anonymous functions: I can define them "on
% the fly", which means without writing another line of code. 

% Put these on the plot
plot(t_1, spline(t_1), 'color', 'r', 'marker', 's', 'markersize', 12, ...
'MarkerFaceColor', 'r', 'DisplayName', "Temp = 20")
plot(t_2, spline(t_2), 'color', 'r', 'marker', 's', 'markersize', 12, ...
'markerfacecolor', 'r', 'DisplayName', "Temp = 20")

%% Task 8 – Newton's law of cooling
k = 0.2;
odefun = @(t, T) -k*(T - spline(t));
[t, T] = ode45(odefun, [0, 24], 20);
plot(t, T, 'displayname', 'Indoor temp', 'linewidth', 3)

%% %%%%%%%%%%%%%%%%% Optional tasks below %%%%%%%%%%%%%%%%%%%%%%%%
%% Task 9 – average daily temperature
avg_temp_data = 1/24 * trapz(hour, temp)
avg_temp_spline = 1/24 * integral(spline, 0, 24)

%% Task 10 – plot the derivative of the data in two ways

% Start by making a new figure with temperature on top
deriv_fig = figure();
subplot(2, 1, 1)
plot(hour, temp, 'marker', 'o', 'DisplayName','Temp data', 'linewidth', 3, ...
            'linestyle', 'none')
hold on
plot(t_plot, spline(t_plot), 'linewidth', 3)
ylabel("${}^\circ C$", 'interpreter', 'latex')


% Method 1: Take derivative of data, interpolate result
% Use second-order centered difference
deriv_data = (temp(3:end) - temp(1:end-2))/(2*3);

% better - use second-order at left and right endpoint
second_order_left = (-3*temp(1) + 4*temp(2) - temp(3))/(2*3);
second_order_right = (3*temp(end) - 4*temp(end-1) + temp(end-2))/(2*3);
deriv_data = [second_order_left, deriv_data, second_order_right];

% Plot 
subplot(2, 1, 2)
%plot(hour(2:end-1), deriv_data, 'marker', 'o', 'markersize', 12, ...
%                    'LineStyle', 'none', 'linewidth', 3)
plot(hour, deriv_data, 'marker', 'o', 'markersize', 12, ...
    'LineStyle', 'none', 'linewidth', 3, 'displayname', 'deriv of data')
hold on 

%spline_deriv_data = interp1(hour(2:end-1), deriv_data, t_plot, 'spline');
spline_deriv_data = interp1(hour, deriv_data, t_plot, 'spline');


plot(t_plot, spline_deriv_data, 'linewidth', 3, 'displayname', ...
        'deriv of data, spline interpolant')
ylabel("${}^\circ C$ per hour", "interpreter", 'latex')
xlabel("Hours after midnight")

% Method 2: Take derivative of spline function
h = 0.1;
deriv_spline = @(t) (spline(t + h) - spline(t - h))/(2*h);

plot(t_plot, deriv_spline(t_plot), 'linewidth', 3)


%% Task 11
% Create and plot regression lines / curves
figure()
plot(hour, temp, 'marker', 'o', 'DisplayName','Temp data', 'linewidth', 3)
xlabel("Hours after midnight")
ylabel("Temperature (Celsius)")
title("Temperature vs. hour of day")
legend()
hold on
plot(t_plot, interp1(hour, temp, t_plot, 'spline'), 'displayname', ...
    'Cubic Spline', 'linewidth', 3)

% Create linear regression ("line of best fit")
p1 = polyfit(hour, temp, 1);
lin_regression = @(t) p1(1)*t + p1(2);
plot(t_plot, lin_regression(t_plot), 'displayname', 'Linear regression', ...        
            'linewidth', 3, 'linestyle', '--')

% Plot the cubic regression as well
p3 = polyfit(hour, temp, 3);
plot(t_plot, polyval(p3, t_plot), 'displayname', 'Cubic regression', ...
        'LineWidth', 3, 'linestyle', '--')
set(gca, 'fontsize', 24)

% The regression lines are not appropriate here. They show the *trend* of
% the data, they aren't used for predicting what's happening *in between
% the known data points*. **Interpolating functions** are significantly
% better for the task of interpolating than regression (typically). 
