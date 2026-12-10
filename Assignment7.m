
clc;
clear;
close all;

% Evaluation Function
f = @(x) -(x-3)^2 + 10;

% Initial State
current = 0;
step = 1;

while true

    % Calculate current value
    current_value = f(current);

    % Generate neighbours
    neighbours = [current-1, current+1];

    % Calculate neighbour values
    values = [f(neighbours(1)), f(neighbours(2))];

    % Display current state
    fprintf('\nStep %d\n', step);

    fprintf('Current State: x = %d, f(x) = %.2f\n', ...
        current, current_value);

    fprintf('Neighbour x = %d, f(x) = %.2f\n', ...
        neighbours(1), values(1));

    fprintf('Neighbour x = %d, f(x) = %.2f\n', ...
        neighbours(2), values(2));

    % Find best neighbour
    [best_value, idx] = max(values);

    % Check whether better neighbour exists
    if best_value > current_value

        current = neighbours(idx);

        disp('Moving to the BEST neighbour (Steepest Ascent)');

    else

        disp('No Better Neighbour Found');

        disp('Local Optimum Reached');

        break;

    end

    step = step + 1;

end

% Display final state
fprintf('\nFinal State: x = %d, f(x) = %.2f\n', ...
    current, f(current));
