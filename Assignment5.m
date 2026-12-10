
clc;
clear;
close all;

% Initial and Goal State
start = 'CBA';
goal = 'ABC';

% Open List
open = {start};

% Store previous state and operation
parent = containers.Map;
action = containers.Map;

% Initial state has no parent
parent(start) = '';

step = 1;

while ~isempty(open)

    % Calculate heuristic for every state
    h = cellfun(@(x) sum(x ~= goal), open);

    % Select state with minimum heuristic
    [~, idx] = min(h);

    s = open{idx};

    % Remove selected state from Open List
    open(idx) = [];

    % Display current state and heuristic
    fprintf('Step %d: Current State = %s, Heuristic = %d\n', ...
        step, s, sum(s ~= goal));

    step = step + 1;

    % Check goal state
    if strcmp(s, goal)

        disp('Goal State Reached!');
        break;

    end

    % Generate next states by swapping adjacent letters
    for i = 1:length(s)-1

        ns = s;

        % Swap adjacent letters
        ns([i i+1]) = ns([i+1 i]);

        % Check whether state already exists
        if ~isKey(parent, ns)

            % Store previous state
            parent(ns) = s;

            % Store operation performed
            action(ns) = sprintf('Swap %c and %c', ...
                s(i), s(i+1));

            % Add new state to Open List
            open{end+1} = ns;

        end
    end
end

% Display solution path
if strcmp(s, goal)

    disp('Final Solution Path:');

    path = {goal};
    current = goal;

    while ~strcmp(current, start)

        current = parent(current);
        path = [{current}, path];

    end

    for i = 1:length(path)

        fprintf('%s', path{i});

        if i < length(path)
            fprintf(' -> ');
        end

    end

    fprintf('\n');

    % Display actions
    disp('Actions:');

    for i = 2:length(path)
        disp(action(path{i}));
    end

else

    disp('Goal Not Reached');

end
