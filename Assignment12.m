
clc;
clear;
close all;

X = [0 0;
    0 1;
    1 0;
    1 1];

T = [0;
    1;
    1;
    0];

input_neurons = 2;
hidden_neurons = 2;
output_neurons = 1;

learning_rate = 0.5;
epochs = 10000;

W1 = rand(hidden_neurons, input_neurons);
b1 = rand(hidden_neurons, 1);

W2 = rand(output_neurons, hidden_neurons);
b2 = rand(output_neurons, 1);

sigmoid = @(x) 1 ./ (1 + exp(-x));
sigmoid_derivative = @(y) y .* (1 - y);

for epoch = 1:epochs

    for i = 1:4

        z1 = W1 * X(i,:)' + b1;
        a1 = sigmoid(z1);

        z2 = W2 * a1 + b2;
        y = sigmoid(z2);

        error = T(i) - y;

        delta_output = error .* sigmoid_derivative(y);
        delta_hidden = (W2' * delta_output) .* sigmoid_derivative(a1);

        W2 = W2 + learning_rate * delta_output * a1';
        b2 = b2 + learning_rate * delta_output;

        W1 = W1 + learning_rate * delta_hidden * X(i,:);
        b1 = b1 + learning_rate * delta_hidden;

    end
end

disp('XOR Neural Network Output:');

for i = 1:4

    z1 = W1 * X(i,:)' + b1;
    a1 = sigmoid(z1);

    z2 = W2 * a1 + b2;
    y = sigmoid(z2);

    disp([X(i,:) y round(y)]);

end
