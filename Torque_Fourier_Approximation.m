clear; clc; close all;

% Given Parameters
J = 0.1;                % Inertia (kg m^2)
d = 0.05;               % Shaft Diameter (m)
L = 1;                  % Shaft  Length (m)
G = 80e9;               % Shear Modulus (Pa)
Mto = 1000;             % Transmitted Torque (Nm)
rpm = 1000;             % Rotational Speed

% Shaft Torsional Stiffness
Jt = pi*d^4/32;         % Polar Moment of Inertia
kt = G*Jt/L;            % Torsional Stiffness

% Natural Frequency
wn = sqrt(kt/J);

% Excitation Frequency
w = 2*pi*rpm/60;        % rad/s

% Time Period of Torque Fluctuation
tau = (2*pi/w);         % Period
t1 = (15/16)*tau;       % Time where tooth exists

% Time Vector
t = linspace(0, tau, 2000);

% Piecewise Torque Function M(t)
Mt = zeros(size(t));

for i = 1 : length(t)
    if t(i) <= t1
        Mt(i) = Mto;
    else
        Mt(i) = 0;
    end
end

% Fourier Coefficients
Nmax = 20;
a0 = (2/tau)*trapz(t,Mt);
an = zeros(1,Nmax);
bn = zeros(1,Nmax);

for n = 1 : Nmax
    an(n) = (2/tau)*trapz(t, Mt.*cos(n*w*t));
    bn(n) = (2/tau)*trapz(t, Mt.*sin(n*w*t));    
end

% Term Counts
terms = [1 2 5 10 20];

% Excitation Fourier Approximation
figure
hold on

for k = 1:length(terms)   
    N = terms(k);
    M_series = a0/2*ones(size(t));    
    for n = 1:N
        M_series = M_series + an(n)*cos(n*w*t) + bn(n)*sin(n*w*t);
    end   
    plot(t,M_series,'LineWidth',1.5)    
end

plot(t,Mt,'k','LineWidth',2)   % Actual Excitation

legend('1 term','2 terms','5 terms','10 terms','20 terms','Actual M(t)')
title('Excitation Torque Fourier Approximation')
xlabel('Time (s)')
ylabel('Torque (Nm)')
grid on

% Response Calculation
figure
hold on

for k = 1:length(terms)    
    N = terms(k);
    theta = zeros(size(t));    
    for n = 1:N       
        den = (kt - J*(n*w)^2);       
        theta = theta + (an(n)*cos(n*w*t) + bn(n)*sin(n*w*t))/den;       
    end    
    theta = theta + a0/(2*kt);    
    plot(t,theta,'LineWidth',1.5)    
end

legend('1 term','2 terms','5 terms','10 terms','20 terms')
title('Torsional Vibration Response')
xlabel('Time (s)')
ylabel('\theta(t)  (rad)')
grid on