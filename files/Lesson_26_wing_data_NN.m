close all; clear; clc;

%% In this file, we train a simple 1-layer Neural Net on the wing data

%% Load in the data and plot it
data = readtable('wing_lift_curve.csv');
ind = data.angle_deg;
dep = data.lift_coefficient;

%% Train-test split
rng_num = 21; % Setup random number generator
rng(rng_num)  % Setup random number generator

% Take the N indices in the dataset and randomly permute them
N = length(ind);
rand_indices = randperm(N);


% We will use 70% of the data. Select 70% of the data for training 
n_train = round(0.70*N);

% Save training data
train_id = rand_indices(1:n_train);
ind_train = ind(train_id);
dep_train = dep(train_id);

% Save testing data using the remaining 30% of the data
test_id = rand_indices(n_train+1:end);
ind_test = ind(test_id);
dep_test = dep(test_id);

%% Z-score scaling
% Scale independent variable
mu_ind = mean(ind_train);
std_ind = std(ind_train);
ind_train_z = (ind_train - mu_ind)/std_ind;
ind_test_z = (ind_test - mu_ind)/std_ind;

% Scale dependent variable
mu_dep = mean(dep_train);
std_dep = std(dep_train);
dep_train_z = (dep_train - mu_dep)/std_dep;
dep_test_z = (dep_test - mu_dep)/std_dep;

%% Plot
% some colors (RGB values) for plotting
gray = [0.65 0.65 0.65];
dark_gray = [0.4 0.4 0.4];

train_test_fig = figure();

dark_gray = [0.4 0.4 0.4]; % Color for plotting training data

% Plot the training and testing data, highlighting each part
% First plot training data, using filled in blue dots
plot(ind_train, dep_train, 'o', 'MarkerFaceColor', dark_gray, ...
    'DisplayName', 'training data (70%)')
hold on
% Then plot testing data, filling in dots in white
plot(ind_test, dep_test, 'o', 'MarkerFaceColor', 'white', ...
    'DisplayName', 'test data (30%)')

xlabel('Angle of attack (degrees)', 'FontSize', 18)
ylabel('Lift coefficient', 'FontSize', 18)
legend('Location', 'southeast', 'FontSize', 20)
title('NN for wing data', 'FontSize', 24)
xlim([-12 62])
ylim([-1 1.7])
grid on


%% Neural network fit set up

% First define function for single neuron. If we define this as a function,
% then it is a *global variable* so other functions can use it. 
function s = sigma(z)
    s = 1./(1+exp(z));
end

% Then define the candidate function for regression - most of the work is
% here!
function yhat = neural_model(x, params)
    % This function calculates the "model" function that we use to
    % create our simple neural net using regression.
    % This is like the y = @(x) m*x + b
    % or
    % y_model = @(x, mu, sigma2) 1/sqrt(2*pi*sigma2)*exp(-(x-mu).^2/(2*sigma2))
    %
    % Inputs:
    %     - x = the independent variable input
    %     - params = an array of all the parameters used to create the model.
    %                  Note that we will need to unpack the parameters in a smart way!
    %             - params need to be input as:
    %                 [A, c_1, m_1, b_1, c_2, m_2, b_2, ..., c_n, m_n, b_n]
    % Outputs:
    %     - yhat = The model prediction at x, consisting of the sum of weighted neurons

    % First, unpack the bias, A. It is treated differently because it's not
    % part of the sum.
    A = params(1);

    % Next, unpack each of the values of c, m, and b
    c = params(2:3:end); % c_1 is the 2nd element in params, c_2 is the 5th, etc.
    m = params(3:3:end); % m_1 is the 3rd element in params, m_2 is the 6th, etc.
    b = params(4:3:end); % b_1 is the 4th element in params, b_2 is the 7th, etc.

    % Now we sum them. We will keep track of the sum with "total"
    total = A; % total begins at A, then we loop to do the sum.
    for k = 1:length(c)
        % Add to total using the weighted neuron
        total = total + c(k)*sigma(m(k)*x + b(k)); 
    end
    yhat = total; % The final output, at the end of the sum, is yhat. 
end

% Define the loss, which we need to minimize. This is exactly the same as
% before. 
function E = MSE(y, yhat)
    N = length(y);
    E = 1/N * sum( (yhat - y).^2 );
end

%% Minimize loss for this model - fminsearch
% We have everything set up now. We need to minimize MSE for this model
% now.

disp("==== NN using fminsearch ====") % message to say we are working with fminsearch

% Start with 1 neuron (A + c_1*sigma(m_1*x+b_1)). 🚨 Change this later.
num_neurons = 5;
rng(rng_num) % Set random number again.
% Every optimization algorithm needs an initial guess. We choose it
% randomly because we don't have a better guess right now.
params_init = randn(1, 3*num_neurons + 1);  % 3*n+1

% Define the loss function. This is the MSE of the model with the
% scaled independent training data compared to the scaled dependent
% training data
loss = @(params) MSE(dep_train_z, neural_model(ind_train_z, params));

% fminsearch to optimize!
%params_fmin = fminsearch(loss, params_init);

% 🚨 TRY fminsearh as above, then come back to this
% We can improve fminsearch with:
opts = optimset('MaxFunEvals', 1e8, 'MaxIter', 1e8);
params_fmin = fminsearch(loss, params_init, opts);

% Display results, just to understand what we are looking at
disp("According to fminsearch, optimal parameters for " + num_neurons + "-neuron model are ")
disp(params_fmin)

% Define the model function - this is the NN.
% Note that we need to scale: this should input and output raw variables
fmin_model = @(x) std_dep*neural_model((x - mu_ind)/std_ind, params_fmin) + mu_dep;

% Plot the model on top of the data
display_name = num_neurons + "-neuron network (fminsearch)";
plotting = linspace(min(ind), max(ind), 1000); % Data for plotting
plot(plotting, fmin_model(plotting), 'LineStyle', '--', 'LineWidth', 3, ...
            'DisplayName', display_name, 'color', 'b')


% We can also calculate the error for testing error for this model
disp("fminsearch test MSE = " + MSE(dep_test, fmin_model(ind_test)))
%{

%% Minimize loss for this model - gradient descent
% 🚨 WE WILL DO THIS AFTER fminsearch

% fminsearch works well with a small number of neurons, if we increase the 
% number of allowed iterations. We will explore using gradient descent to 
% solve this optimization problem for two reasons:
%   - fminsearch breaks down for high dimensions, GD is more robust
%   - GD allows us to keep track of the iterations, which can help us
%       understand how we learn the coefficients for the model.

% Gradient descent needs the derivative of the loss function. MSE_grad
% implements that and is defined at the very bottom of this code. 

disp(' ') % line break in the display
disp("==== NN using GD ====") % message to say we are working with GD

% Gradient descent
h = 0.3;
max_steps = 20000;
tol = 1e-3;
p = params_init;
for k = 1:max_steps
    grad = MSE_grad(p, ind_train_z, dep_train_z);
    if norm(grad)<tol
        disp("Gradient descent converged in " + (k-1) + " iterations");
        break
    else
        p = p - h*grad;
    end
end
params_gd = p; % Optimal parameters

% Display results, just to understand what we are looking at
disp("According to gradient descent, optimal parameters for " + num_neurons + "-neuron model are ")
disp(params_gd)

% Create model
gd_model = @(x) std_dep*neural_model((x - mu_ind)/std_ind, params_gd) + mu_dep;

% Calculate and display testing error
disp("Gradient descent test MSE = " + MSE(dep_test, gd_model(ind_test)))

% Plot model
display_name = num_neurons + "-neuron network (Gradient Descent)";
plotting = linspace(min(ind), max(ind), 1000); % Data for plotting
plot(plotting, gd_model(plotting), 'LineWidth', 2, ...
        'DisplayName', display_name)

%}
%% We can also keep track of the loss for each iteration of gradient descent to see how it's working
% 🚨 Do the other stuff first. Check this out once we are okay with the modeling.
%{
p = params_init;

% Keep track of training error
GD_train_loss = zeros(1, length(max_steps));
GD_train_loss(1) = MSE(dep_train_z, neural_model(ind_train_z, p));

% Keep track of testing error
GD_test_loss = zeros(1, length(max_steps));
GD_test_loss(1) = MSE(dep_test_z, neural_model(ind_test_z, p));

% Do gradient descent
for k = 1:max_steps
    grad = MSE_grad(p, ind_train_z, dep_train_z);
    if norm(grad)<tol
        disp("Gradient descent converged in " + (k-1) + " iterations");
        break
    else
        p = p - h*grad;
        GD_train_loss(k+1) = MSE(dep_train_z, neural_model(ind_train_z, p));
        GD_test_loss(k+1) = MSE(dep_test_z, neural_model(ind_test_z, p));
    end
end
GD_train_loss = GD_train_loss(1:k); % Cut off extra zeros. 
GD_test_loss = GD_test_loss(1:k);

% Display error
GD_loss_fig = figure();
semilogy(GD_train_loss, '-bo', 'linewidth', 2)
hold on
semilogy(GD_test_loss, '-rd', 'linewidth', 2)
xlabel("GD Iteration count")
ylabel("log(Training error)")
title("Error as a function of GD iteration")
legend("Training error", "Testing error", "Location", "Northeast")
set(gca, 'FontSize', 20)
%}


%% Gradient function for MSE
function g = MSE_grad(params, x, y)
    % Gradient of the MSE loss for the neural net.
    %{
        INPUTS:
            - params = list of parameters,
                [A, c_1, m_1, b_1, c_2, m_2, b_2, ..., c_n, m_n, b_n]
            - x = independent variable of input data
            - y = dependent variable of input data

        OUTPUT:
            - g = the gradient of the MSE Loss, with respect to params
    %}

    % Unpack the parameters, just like in neural_model
    c = params(2:3:end); 
    m = params(3:3:end); 
    b = params(4:3:end);
    N = length(y); 
    
    % Calculate the residuals: model prediction minus data
    r = neural_model(x, params) - y;

    % We need the derivative with respect to the C values, 
    dE_dc = zeros(size(c)); % Derivative wrt c, n of these
    dE_dm = zeros(size(m)); % Derivative wrt m, n of these
    dE_db = zeros(size(b)); % Derivative wrt b, n of these
    for k = 1:length(c)
        s = sigma(m(k)*x + b(k));  % sigmoid
        ds = s.*(1 - s);           % derivative of sigmoid
        dE_dc(k) = 2/N * sum(r.*s);             % Chain rule!
        dE_dm(k) = 2/N * sum(r.*c(k).*ds.*x);   % Chain rule!
        dE_db(k) = 2/N * sum(r.*c(k).*ds);      % Chain rule!
    end
    g = zeros(size(params));               % Setup the gradient
    g(1) = 2/N * sum(r);   % The derivative wrt A
    g(2:3:end) = dE_dc;    % Derivative wrt cs
    g(3:3:end) = dE_dm;    % Derivative wrt ms
    g(4:3:end) = dE_db;    % Derivative wrt bs
end
