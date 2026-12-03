clc;
clear;
 
% Graph (Adjacency List)
graph.A = {'B','C'};
graph.B = {'D'};
graph.C = {'E'};
graph.D = {'G'};
graph.E = {'G'};
graph.G = {};
 
% Heuristic Values
h.A = 6; h.B = 4; h.C = 5;
h.D = 2; h.E = 3; h.G = 0;
 
start = 'A';
goal = 'G';
 
open = {start};
parent = containers.Map;
parent(start) = '';
 
disp("Best First Search Traversal:");
 
while ~isempty(open)
 
    % Select node with minimum heuristic
    hvals = cellfun(@(x) h.(x), open);
    [~, idx] = min(hvals);
    current = open{idx};
    open(idx) = [];
 
    disp(["Expanding Node: " current]);
 
    if strcmp(current, goal)
        break;
    end
 
    % Expand neighbours
    for i = 1:length(graph.(current))
        child = graph.(current){i};
 
        if ~isKey(parent, child)
            parent(child) = current;
            open{end+1} = child;
        end
    end
end
 
disp("Final Path from Start to Goal:");
 
path = {};
s = goal;
while ~isempty(s)
    path{end+1} = s;
    s = parent(s);
end
 
path = fliplr(path);
disp(path);
