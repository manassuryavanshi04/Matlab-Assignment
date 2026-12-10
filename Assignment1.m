clc;
clear;
close all;

% Initial and Goal State
start = [1 2 3;
    0 4 6;
    7 5 8];

goal = [1 2 3;
    4 5 6;
    7 8 0];

current = start;
moves = 0;

while ~isequal(current, goal)

    % Find position of blank (0)
    [r, c] = find(current == 0);

    bestH = inf;

    % Up, Down, Left, Right
    directions = [-1 0;
        1 0;
        0 -1;
        0 1];

    for i = 1:4

        x = r + directions(i, 1);
        y = c + directions(i, 2);

        % Check valid move
        if x >= 1 && x <= 3 && y >= 1 && y <= 3

            temp = current;

            % Swap blank with adjacent tile
            temp(r, c) = temp(x, y);
            temp(x, y) = 0;

            % Calculate Manhattan Distance
            h = 0;

            for t = 1:8

                [a, b] = find(temp == t);
                [p, q] = find(goal == t);

                h = h + abs(a-p) + abs(b-q);

            end

            % Select state with minimum heuristic
            if h < bestH

                bestH = h;
                bestState = temp;

            end
        end
    end

    % Update current state
    current = bestState;
    moves = moves + 1;

    % Display current state
    disp('Current State:');
    disp(current);

end

disp('Goal Reached!');
disp(['Total Moves: ', num2str(moves)]);