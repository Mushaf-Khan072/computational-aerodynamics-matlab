%% Elementary Flows: Streamlines, Velocity Field, and Pathlines
% This script simulates elementary flows and visualizes streamlines, velocity
% fields, and pathlines around a body.

% --- Functions Section: Elementary Flows ---
% Uniform Flow Function
function [u, v, psi] = UniformFlow(U, x, y)
u = U * ones(size(x)); % Velocity in x-direction
v = zeros(size(y));    % Velocity in y-direction
psi = U * y;           % Stream function
end

% Source/Sink Flow Function
function [u, v, psi] = SourceFlow(strength, x, y)
r = sqrt(x.^2 + y.^2); % Radial distance
u = (strength / (2 * pi)) .* (x ./ r.^2);
v = (strength / (2 * pi)) .* (y ./ r.^2);
psi = (strength / (2 * pi)) .* log(r);
end

% Doublet Flow Function
function [u, v, psi] = DoubletFlow(strength, x, y)
r = sqrt(x.^2 + y.^2); % Radial distance
theta = atan2(y, x);   % Angle
u = -(strength / (2 * pi)) .* ((x.^2 - y.^2) ./ r.^4);
v = -(strength / (2 * pi)) .* (2 .* x .* y ./ r.^4);
psi = -(strength / (2 * pi)) .* (sin(theta) ./ r);
end

% --- Main Script: Visualization ---
% Grid Definition
x = linspace(-2, 2, 100);
y = linspace(-2, 2, 100);
[X, Y] = meshgrid(x, y);

% Superimpose Flows
U = 4; % Uniform flow strength
strength_source = 2; % Source strength
strength_doublet = 2; % Doublet strength

[u_uniform, v_uniform, psi_uniform] = UniformFlow(U, X, Y);
[u_source, v_source, psi_source] = SourceFlow(strength_source, X, Y);
[u_doublet, v_doublet, psi_doublet] = DoubletFlow(strength_doublet, X, Y);

% Combine Flows
u = u_uniform + u_source + u_doublet;
v = v_uniform + v_source + v_doublet;
psi = psi_uniform + psi_source + psi_doublet;

% --- Streamlines Plot ---
figure;
contour(X, Y, psi, 50, 'LineWidth', 1.2); % Streamlines
hold on;
quiver(X, Y, u, v, 'r'); % Velocity field
title('Streamlines and Velocity Field');
xlabel('x-axis');
ylabel('y-axis');
grid on;
axis equal;
hold off;

% --- End of Script ---