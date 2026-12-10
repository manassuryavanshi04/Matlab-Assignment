
clc;
clear;
close all;

% Graph (Adjacency List)
graph.A = {'B', 'C'};
graph.B = {'D'};
graph.C = {'E'};
graph.D = {'G'};
graph.E = {'G'};
graph.G = {};

% Heuristic Values
h.A = 6;
h.B = 4;
h.C = 5;
h.D = 2;
h.E = 3;
h.G = 0;

% Initial and Goal State
start = 'A';
goal = 'G';

% Open List
open = {start};

% Parent Map
parent = containers.Map;
parent(start) = '';

disp('Best First Search Traversal:');

while ~isempty(open)

    % Select node with minimum heuristic
    hvals = cellfun(@(x) h.(x), open);

    [~, idx] = min(hvals);

    current = open{idx};

    % Remove selected node
    open(idx) = [];

    fprintf('Expanding Node: %s\n', current);

    % Check goal
    if strcmp(current, goal)
        break;
    end

    % Expand neighbours
    for i = 1:length(graph.(current))

        child = graph.(current){i};

        % Check whether node is visited
        if ~isKey(parent, child)

            parent(child) = current;

            open{end+1} = child;

        end
    end
end

% Display final path
disp('Final Path from Start to Goal:');

path = {};

s = goal;

while ~isempty(s)

    path{end+1} = s;

    s = parent(s);

end

% Reverse path
path = fliplr(path);

disp(path);
