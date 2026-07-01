% Assignment 3: PBL - Vibration and Aeroelasticity
% Problem 2: SDOF System under Square Wave Excitation
clear; clc; close all;

%% 1. System Parameters
m = 1;                  % Mass [cite: 54]
c = 0.7;                % Damping coefficient [cite: 54]
k = 1;                  % Stiffness [cite: 54]

% Excitation Parameters
T = 20;                 % Time period in seconds [cite: 55]
w = 2*pi / T;           % Fundamental frequency (pi/10 rad/s) [cite: 55]

% Derived System Properties
wn = sqrt(k/m);         % Natural frequency (1 rad/s) [cite: 56]
zeta = c / (2*sqrt(k*m)); % Damping ratio (0.35) [cite: 60]

%% 2. Simulation Setup
t = linspace(0, 40, 1000); % Time vector for two periods (0 to 40s)
terms_to_plot = [1, 2, 5, 10, 20]; % Required terms for the assignment [cite: 4]
colors = lines(length(terms_to_plot)); % Color palette for distinct lines

% Initialize figures
fig_exc = figure('Name', 'Excitation F(t)', 'Position', [100, 100, 800, 500]); 
hold on; grid on;
fig_res = figure('Name', 'Response x(t)', 'Position', [150, 150, 800, 500]); 
hold on; grid on;

%% 3. Calculate and Plot Term-wise Solutions
for i = 1:length(terms_to_plot)
    N = terms_to_plot(i);
    
    F_approx = zeros(size(t));
    x_approx = zeros(size(t));
    
    % Loop to sum the first N *non-zero* (odd) Fourier terms
    for k_idx = 1:N
        n = 2*k_idx - 1; % Generates odd harmonics: 1, 3, 5, 7...
        
        % Fourier coefficient for Square Wave (bn) [cite: 77]
        bn = 4 / (n * pi); 
        
        % Add to Excitation Approximation [cite: 86]
        F_approx = F_approx + bn * sin(n * w * t);
        
        % Response Calculation
        r_n = (n * w) / wn; % Frequency ratio for the nth harmonic
        
        % Steady-state amplitude and phase for the nth harmonic
        X_n = (bn / k) / sqrt((1 - r_n^2)^2 + (2 * zeta * r_n)^2);
        phi_n = atan2(2 * zeta * r_n, 1 - r_n^2);
        
        % Add to Response Approximation
        x_approx = x_approx + X_n * sin(n * w * t - phi_n);
    end
    
    % Plot Excitation
    figure(fig_exc);
    plot(t, F_approx, 'Color', colors(i,:), 'LineWidth', 1.5, ...
        'DisplayName', sprintf('%d Terms', N));
    
    % Plot Response
    figure(fig_res);
    plot(t, x_approx, 'Color', colors(i,:), 'LineWidth', 1.5, ...
        'DisplayName', sprintf('%d Terms', N));
end

%% 4. Finalize Plots (Formatting for Rubric)
% Format Excitation Plot [cite: 7]
figure(fig_exc);

% Generate exact square wave for visual reference
F_exact = square(w * t); 
plot(t, F_exact, 'k--', 'LineWidth', 1.2, 'DisplayName', 'Exact Square Wave');
xlabel('Time [s]', 'FontWeight', 'bold'); 
ylabel('F(t)', 'FontWeight', 'bold');
title('Excitation Force: Term-wise Approximation', 'FontSize', 14);
legend('show', 'Location', 'northeastoutside');
axis([0 40 -1.5 1.5]);

% Format Response Plot [cite: 7]
figure(fig_res);
xlabel('Time [s]', 'FontWeight', 'bold'); 
ylabel('x(t)', 'FontWeight', 'bold');
title('System Response: Term-wise Solutions', 'FontSize', 14);
legend('show', 'Location', 'northeastoutside');
axis([0 40 -2 2]);
