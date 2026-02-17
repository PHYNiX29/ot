clc
clear all
clear figure

% ---------------- Phase 1 : Input Parameters ----------------

% Minimize Z = 3x1 - 5x2
% Subject to:
% x1 + x2 <= 6
% 2x1 - x2 <= 9
% x1, x2 >= 0

c = [6 5];
A = [1 2;
     3 1
     2 3];
b = [10; 12; 14];

z = @(X) c*X;

m = size(A,1);
n = size(A,2);

% ---------------- Phase 2 : Plot Constraint Lines ----------------

figure
hold on
grid on
xlabel('x1')
ylabel('x2')
title('Graphical Method')

% Range of x1
x1 = linspace(0, max(b./A(:,1)) + 1, 200);

for i = 1:m
    x2 = (b(i) - A(i,1)*x1) / A(i,2);
    plot(x1, x2, 'LineWidth', 2)
end

% Plot axes
plot(x1, zeros(size(x1)), 'm')
plot(zeros(size(x1)), x1, 'm')

% ---------------- Phase 3 : Generate Corner Points ----------------

corner_points = [];

% Add non-negativity constraints
A_ext = [A; eye(2)];
b_ext = [b; 0; 0];

total_constraints = size(A_ext,1);

for i = 1:total_constraints
    for j = i+1:total_constraints
        
        A_pair = [A_ext(i,:); A_ext(j,:)];
        b_pair = [b_ext(i); b_ext(j)];
        
        if det(A_pair) ~= 0
            X = A_pair \ b_pair;
            
            if all(X >= 0)
                corner_points = [corner_poi nts X];
            end
        end
    end
end

disp('All Corner Points:');
disp(corner_points);

% ---------------- Phase 4 : Feasible Corner Points ----------------

feasible_points = [];
Z_values = [];

for i = 1:size(corner_points,2)
    
    X = corner_points(:,i);
    
    if all(A*X <= b)
        
        feasible_points = [feasible_points X];
        
        plot(X(1), X(2), 'ro', 'MarkerSize',8,'MarkerFaceColor','r')
        
        Z_values = [Z_values z(X)];
    end
end

disp('Feasible Corner Points:');
disp(feasible_points);

disp('Z values at Feasible Points:');
disp(Z_values);

% ---------------- Phase 5 : Optimal Solution ----------------

if isempty(feasible_points)
    disp('No Feasible Solution Exists')
else
    [optval, index] = max(Z_values);   % Change to max() for maximization
    optsol = feasible_points(:,index);
    
    % Mark optimal point
    plot(optsol(1), optsol(2), 'ks', 'MarkerSize',12,'MarkerFaceColor','y')
    
    disp('Optimal Solution:');
    disp(optsol);
    
    disp('Optimal Value:');
    disp(optval);
end

hold off
