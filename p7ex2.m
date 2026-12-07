% 2. Simulate slow vs fast tipping (extended time)
r_minus = 0.75;
delta_r = 0.5;
P0 = 5.78; 
H0 = 16.9; 

% (a) Slow shift: start at -5/eps, run until t = 200
eps_slow = 10^(-1);
tspan_slow = [-5/eps_slow, 200]; 
[t_slow, y_slow] = ode45(@(t,y) plant_herbivore(t, y, r_minus, delta_r, eps_slow), tspan_slow, [P0, H0]);

% (b) Fast shift: start at -5/eps, run until t = 200
eps_fast = 10^0;
tspan_fast = [-5/eps_fast, 200]; 
[t_fast, y_fast] = ode45(@(t,y) plant_herbivore(t, y, r_minus, delta_r, eps_fast), tspan_fast, [P0, H0]);

% Plot trajectories in the P-H plane
figure;
plot(y_slow(:,1), y_slow(:,2), 'b', 'LineWidth', 1.5); hold on;
plot(y_fast(:,1), y_fast(:,2), 'r', 'LineWidth', 1.5);
plot(P0, H0, 'k*', 'MarkerSize', 10, 'LineWidth', 1.5);

xlabel('Plant Population (P)');
ylabel('Herbivore Population (H)');
title('Rate-Tipping in Plant-Herbivore Model');
legend('Slow \epsilon = 10^{-1} (Tracks Equilibrium)', 'Fast \epsilon = 10^{0} (Tips to P-only)', 'Start');
grid on; hold off;
