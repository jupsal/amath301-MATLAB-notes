close all; clear; clc;

%% ---------- The effect of scaling on GD for MSE loss ---------- %%

%% Start with contour plot for line of best fit MSE
% Start with the data
year = [2018, 2019, 2020, 2021, 2022, 2023, 2024];
X = year - 2018; % Years from 2018
salary = [710000, 786140, 796400, 859700, 882100, 912500, 961900]; % Ana Mari Cauce's salary

X = (X - mean(X))/std(X);
salary = (salary - mean(salary))/std(salary);

% Plot raw data
data_figure = figure();
plot(X, salary, 'marker', 'o', 'linestyle', 'None', 'linewidth', 4)
xlabel("Years from 2018")
ylabel("Salary ($)")
title("Ana Mari Cauce's Salary")
set(gca, 'fontsize', 24)
hold on 
format bank % Formats outputs to dollars

% Plot loss function - already done for you
MSE_figure = figure();
% Start with linspaces
m_plot = linspace(-3, 3, 100);
b_plot = linspace(-4, 4, 100);
% Grid it
[M_grid, B_grid] = meshgrid(m_plot, b_plot);
contour(M_grid, B_grid, MSE_plot(M_grid, B_grid, X, salary), 300);
colorbar
xlabel("m (slope)")
ylabel("b (y intercept)")
title("MSE (units: $) for line of best fit, salary data")
set(gca, 'fontsize', 24)
hold on

%% Optimize using gradient descent
p = [0, -3]; % Initial guess, m = 0, b = -3
h = 0.05; % small step size
tol = 1e-6; % tolerance
max_iter = 1000;

% We want to plot the iterations on the contour plot, so we need to keep
% track of each iteration. Each iteration is a pair of (m, b) values, so we
% need to keep track of something with 2*max_iter values. 
% We will create an array p_arr. Each column of p_arr will be an (m, b)
% pair. Then we will fill in the rows.
p_arr = zeros(2, max_iter); % 2 rows, max_iter columns

% The first column is the initial guess, p
p_arr(:, 1) = p; % Remember p_arr(:, 1) means "all rows, first column"

% Gradient descent below
for k = 1:max_iter
    % We need to use the gradient for the stopping condition
    if norm(MSE_grad(p, X, salary)) < tol
        min_p = p;
        disp("Minimum found in " + (k-1) + " iterations")
        disp("Minimum at ")
        disp(p)
        break
    else
        p = p - h*MSE_grad(p, X, salary); % GD update step
        % add this to p_arr
        p_arr(:, k+1) = p; % Use the k+1 column because we start with p0 in column 1
    end
end

% p_arr has a bunch of extra zeros. We don't want to plot those. We only
% want to plot up until we converged. Remove the extra zeros at the end.
p_arr = p_arr(:, 1:k); % Take up through k, when we converged

% We want to plot (m, b) coordinates. The first row of p_arr (p_arr(1, :)) 
% is all of the m values. The second row of p_arr (p_arr(2,:)) is all of
% the b values. Those are our coordinates
plot(p_arr(1, :), p_arr(2, :), '-ro', 'linewidth', 2); %'-ro' creates a plot
                                                    % with red circles and
                                                    % lines in between

% Plot the model we've found 
figure(data_figure); % Go back to the data figure
xplot = linspace(X(1), X(end), 100);
plot(xplot, lin_model(xplot, min_p), 'linewidth', 3)

%% Functions defined for you - you don't need to touch these! 
% We need to redefine the gradient. That's all that changes for GD
function g = MSE_grad(p, x_data, y_data)
    % p is an array representing p(1) = m, p(2) = b
    % x_data and y_data are the data we use for the loss function
    
    % Unpack p 
    m = p(1);
    b = p(2);
    
    N = length(x_data);

    % You don't need to understand these two steps below, they
    %   are the gradient calculation!
    m_derivative = 1/N * sum(2*x_data.*(m*x_data + b - y_data));
    b_derivative = 1/N * sum(2*(m*x_data + b - y_data));
    
    g = [m_derivative, b_derivative];
end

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

% MSE formula
function E = MSE(y, yhat)
    % Inputs:
    %   - y = observed data, the values we are trying to predict. 
    %   - yhat = model predictions for y
    % Output:
    %   - E = the MSE loss

    N = length(y); % how many data points
    E = 1/N * sum( (yhat - y).^2 ); % MSE formula
end

function E = MSE_plot(m, b, x, y)
    % Inputs: 
    %   m = a meshgrid of slopes
    %   b = a meshgrid of y intercepts
    %   x = array of independent variables
    %   y = array of dependent variables
    
    N = length(x); % How much data we have
    
    % compute the sum in a loop
    E = 0;
    for k = 1:N % loop over each data point
        yhat = m.*x(k) + b; % we get a new prediction for each data point
        E = E + (yhat - y(k)).^2; % Add that residual to E
    end
    E = E/N; % divide by N for MSE
end