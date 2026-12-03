clc;
clear;
 
f = @(x) -(x-3)^2 + 10;
 
% Initial state
current = 0;
step = 1;
 
while true
    % Current value
    current_value = f(current);
 
    % Generate neighbours
    neighbor = [current-1, current+1];
    value = [f(neighbor(1)), f(neighbor(2))];
 
    % Display current state
    fprintf("Step %d\n", step);
    fprintf("Current state: x = %d, f(x) = %.2f\n", ...
        current, current_value);
    fprintf("Neighbour state: x = %d, f(x) = %.2f\n", ...
        neighbor(1), value(1));
    fprintf("Neighbour state: x = %d, f(x) = %.2f\n", ...
        neighbor(2), value(2));
 
    % Find best neighbour
    [best_value, idx] = max(value);
 
    if best_value > current_value
        current = neighbor(idx);
        disp("Moving to the best neighbour (Steepest Ascent)");
    else
        disp("No better neighbour found");
        disp("Local optimum reached");
        break;
    end
 
    step = step + 1;
end
 
fprintf("\nFinal state: x = %d, f(x) = %.2f\n", ...
    current, f(current));
