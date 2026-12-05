close all; clear; clc

%% In this file, we look at new data and explore overfitting using training and testing data

%% Load in the data and plot it
data = readtable('wing_lift_curve');
ind = data.angle_deg;
dep = data.lift_coefficient;

raw_fig = figure()
gray = [0.65 0.65 0.65]; % Color for plotting
plot(ind, dep, 'o', 'color', gray, 'markerfacecolor', gray, ...
            'DisplayName', "All data")
hold on
xlabel('Angle of attack (degrees)', 'FontSize', 14)
ylabel('Lift coefficient', 'FontSize', 14)
legend('Location', 'south', 'FontSize', 12)
grid on

%% Split the data into training and testing datasets
rng_num = 8; % Set a random number
rng(rng_num)

% Train test split
N = length(ind);
rand_indices = randperm(N) ;         % shuffled indices 1:N
n_train = round(0.60*N);             % This says 60% of the data should be used for training

% Training data
train_id = rand_indices(1:n_train);   % Choose 60% of the indices for selecting training data
ind_train = ind(train_id);      % <- Independent variable of training data
dep_train = dep(train_id);      % <- Dependent variable of training data

% Testing data
test_id  = rand_indices(n_train+1:end);
ind_test  = ind(test_id);
dep_test  = dep(test_id);

dark_gray = [0.4 0.4 0.4]; % Color for plotting training data

% Plot the training and testing data, highlighting each part
% First plot training data, using filled in blue dots
plot(ind_train, dep_train, 'o', 'MarkerFaceColor', dark_gray, ...
    'DisplayName', 'training data (60%)')

% Then plot testing data, filling in dots in white
plot(ind_test, dep_test, 'o', 'MarkerFaceColor', 'white', ...
    'DisplayName', 'test data (40%)')



%% Scale the data, we need to use the data from the training dataset
% Z score scaling, independent variable first
mu_ind = mean(ind_train);
std_ind = std(ind_train);
ind_train_z = (ind_train - mu_ind)/std_ind;
ind_test_z = (ind_test - mu_ind)/std_ind; % Why do we apply mean and standard dev. of TRAINING data TO the testing data

% Z score the dependent variable too
mu_dep = mean(dep_train);
std_dep = std(dep_train);
dep_train_z = (dep_train - mu_dep)/std_dep;

%% Polynomial regression with polyfit
degrees = [1, 10, 30, 35, 46]; % degree-n polyfit

% We will keep track of the training error and testing error for each model
test_error = zeros(1, length(degrees));
train_error = zeros(1, length(degrees));

for k = 1:length(degrees)
    n = degrees(k);

    disp("====== Degree " + n + " polynomial fit =======")
    coeffs = polyfit(ind_train_z, dep_train_z, n); % <- Train the model; "learn the coefficients"

    % coeffs is trained on scaled data. 
    % We want to calculate the error with the raw data
    dep_train_pred_z = polyval(coeffs, ind_train_z); % Prediction in z score space
    

    % We need to convert to raw data
    dep_train_pred = std_dep*dep_train_pred_z + mu_dep;
    train_error(k) = MSE(dep_train, dep_train_pred); % Calculate the MSE, MSE function defined at end of script
    % Display the calculated error
    disp("Degree " + n + ": train MSE = " + train_error(k))

    % Repeat for testing error
    dep_test_pred_z = polyval(coeffs, ind_test_z);
    dep_test_pred = std_dep*dep_test_pred_z + mu_dep;
    test_error(k) = MSE(dep_test, dep_test_pred);
    disp("Degree " + n + ": test MSE = " + test_error(k))

    % Plot this model on the dataset
    plotting = linspace(min(ind), max(ind), 1000); % Raw data, "x values"
    plotting_z = (plotting - mu_ind)/std_ind; % Z score the plotting variable to input into model <- Z values
    plot(plotting, std_dep*polyval(coeffs, plotting_z) + mu_dep, 'LineWidth', 2, ...
        'DisplayName', "degree " + n)

end
ylim([-1 1.7])
xlim([min(ind)-5, max(ind) + 5])

% Save figure
exportgraphics(gca, "polynomial_overfitting.png");

% Zoom in on end - uncomment to show overfitting at right endpoint.
%{
xlim([50, max(ind)+5])
exportgraphics(gca, 'polynomial_overfitting_zoom.png')
%}

%% Observe how the error changes
err_fig = figure();

semilogy(degrees, train_error, 'o-', 'LineWidth', 2, 'DisplayName', "Training error")
xlabel('Polynomial degree', 'FontSize', 14)
ylabel('MSE', 'FontSize', 14)
hold on

semilogy(degrees, test_error, 'o-', 'LineWidth', 2, 'DisplayName', "Testing error")
grid on
legend('Location', 'Northwest')
title("MSE Error as a function of polynomial degree")
set(gca, 'fontsize', 24)
exportgraphics(gca, "wing_lift_train_test_error.png")


%% MSE function below
function E = MSE(y, yhat)
    N = length(y);
    E = 1/N * sum( (yhat - y).^2 );
end