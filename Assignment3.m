clc;
clear;
close all;

% Initial and Goal State
% A = 4 litre jug
% B = 3 litre jug

start = [0 0];
goal = [2 0];

% Possible operations
moves = {'Fill A', 'Fill B', 'Empty A', 'Empty B', ...
         'Pour A to B', 'Pour B to A'};

% Initialize BFS
queue = {start};
visited = start;

parent = zeros(20, 1);
action = cell(20, 1);

found = false;

while ~isempty(queue)

    current = queue{1};
    queue(1) = [];

    A = current(1);
    B = current(2);

    % Check goal state
    if isequal(current, goal)
        found = true;
        break;
    end

    % Generate next states
    nextStates = [
        4 B;
        A 3;
        0 B;
        A 0;
        A-min(A, 3-B), B+min(A, 3-B);
        A+min(B, 4-A), B-min(B, 4-A)
    ];

    % Explore all possible operations
    for i = 1:6

        next = nextStates(i, :);

        % Check visited states
        if ~ismember(next, visited, 'rows')

            visited = [visited; next];

            queue{end+1} = next;

            n = size(visited, 1);

            % Store parent and operation
            parent(n) = find(ismember(visited, current, 'rows'), 1);

            action{n} = moves{i};

        end
    end
end

% Display solution
if found

    path = find(ismember(visited, goal, 'rows'), 1);

    while parent(path(1)) ~= 0
        path = [parent(path(1)), path];
    end

    disp('Step  Operation       A   B');

    for i = 1:length(path)

        s = visited(path(i), :);

        if i == 1
            op = 'Initial';
        else
            op = action{path(i)};
        end

        fprintf('%2d   %-14s  %d   %d\n', ...
            i-1, op, s(1), s(2));

    end

else

    disp('No Solution Found');

end