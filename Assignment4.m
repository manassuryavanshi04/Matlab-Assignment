clc;
clear;
close all;

% Initial and Goal State
start = 1;
goal = 10;

% BFS Queue
Q = start;

% Visited States
visited = start;

% Parent Map for Solution Path
parent = containers.Map;

parent(num2str(start)) = '';

disp('BFS Traversal Order:');

while ~isempty(Q)

    % Remove first element from queue
    s = Q(1);
    Q(1) = [];

    disp(s);

    % Check goal
    if s == goal
        break;
    end

    % Generate next states
    next = [s+1, s+2];

    for i = 1:2

        ns = next(i);

        % Check valid and visited states
        if ns <= goal && ~ismember(ns, visited)

            visited = [visited ns];

            % Store parent
            parent(num2str(ns)) = num2str(s);

            % Add to queue
            Q = [Q ns];

        end
    end
end

% Print Solution Path
disp('Final Solution Path:');

s = num2str(goal);
path = [];

while ~isempty(s)

    path = [str2double(s), path];

    s = parent(s);

end

disp(path);