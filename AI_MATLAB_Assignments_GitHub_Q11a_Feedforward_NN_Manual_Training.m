clc;
clear;
 
X = [1 2 3 4 5];
T = [2 4 6 8 10];
 
X = X';
T = T';
 
input_neurons = 1;
hidden_neurons = 3;
output_neurons = 1;
 
learning_rate = 0.1;
epochs = 5000;
 
w1 = rand(hidden_neurons, input_neurons);
b1 = rand(hidden_neurons, 1);
 
w2 = rand(output_neurons, hidden_neurons);
b2 = rand(output_neurons, 1);
 
sigmoid = @(X) 1./(1+exp(-X));
sigmoid_derivative = @(X) X.*(1-X);
 
linear = @(X) X;
linear_derivative = @(X) 1;
 
disp("Output Before Training");
 
for i = 1:length(X)
    z1 = w1 * X(i) + b1;
    a1 = sigmoid(z1);
 
    z2 = w2 * a1 + b2;
    y = linear(z2);
 
    fprintf("Input: %d Output: %.3f\n", X(i), y);
end
 
for epoch = 1:epochs
    for i = 1:length(X)
        z1 = w1 * X(i) + b1;
        a1 = sigmoid(z1);
 
        z2 = w2 * a1 + b2;
        y = linear(z2);
 
        error = T(i) - y;
 
        delta_output = error * linear_derivative(z2);
        delta_hidden = (w2' * delta_output) .* sigmoid_derivative(a1);
 
        w2 = w2 + learning_rate * delta_output * a1';
        b2 = b2 + learning_rate * delta_output;
        w1 = w1 + learning_rate * delta_hidden * X(i);
        b1 = b1 + learning_rate * delta_hidden;
    end
end
 
disp(" ");
disp("Output After Training");
 
for i = 1:length(X)
    z1 = w1 * X(i) + b1;
    a1 = sigmoid(z1);
 
    z2 = w2 * a1 + b2;
    y = linear(z2);
 
    fprintf("Input: %d Output: %.3f Target: %d\n", ...
        X(i), y, T(i));
end
