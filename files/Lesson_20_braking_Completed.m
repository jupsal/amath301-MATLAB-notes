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
p1 = polyfit(speed, stopping_dist, 1);
xplot = linspace(speed(1), speed(end), 100);
yplot = polyval(p1, xplot);
plot(xplot, yplot, 'displayname', 'Linear fit', 'linewidth', 3)

%% Task 2: Discuss
%{
 This looks like a reasonable model for much of the dataset,
  but there are issues in a few key places:
   1. The model says that the braking distance for low speeds (like 10 mph) is negative.
       That doesn't make any sense.
   2. The model also underpredicts the braking distance at high speeds.
   3. We can see that there is some curvature to this data, but our model does not
       predict that because it is linear. 
%}

%% Task 3: Degree-2 fit
p2 = polyfit(speed, stopping_dist, 2);
yplot = polyval(p2, xplot);
plot(xplot, yplot, 'displayname', 'Quadratic fit', 'linewidth', 3)

%% Task 4: Discuss
%{
 This model looks better! The curvature of the data is present.
  The quadratic model predicts does not predict negative braking times.
%}

%% Task 5: Calculate MSE 
% Start with linear fit. 
% Calculate residuals first
lin_residuals = (polyval(p1, speed) - stopping_dist);
% Then calculate MSE
lin_MSE = 1/length(speed) * sum(lin_residuals.^2)


% Repeat for the degree-2 fit
% Calculate residuals first
quad_residuals = (polyval(p2, speed) - stopping_dist);
% Then calculate MSE
quad_MSE = 1/length(speed) * sum(quad_residuals.^2)

% We can see that the quadratic MSE is MUCH lower. It is a better fit. 


%% Task 5: Optional task
% Plot the data anew
fig2 = figure();
plot(speed, stopping_dist, 'marker', 'o', 'linestyle', 'None', ...
        'displayname', 'Data', 'markersize', 12);
xlabel("Speed (mph)")
ylabel("Braking Distance (ft)")
title("Braking distance vs. speed")
legend()
set(gca, 'fontsize', 24)
hold on

% Degree-10 fit
p10 = polyfit(speed, stopping_dist, 10);

% Plot it, showing interpolation
yplot = polyval(p10, xplot);
plot(xplot, yplot, 'displayname', 'Degree-10 model', 'linewidth', 3)
