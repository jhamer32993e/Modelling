% Exercise 4: Systematic mapping of the tipping region
r_minus = 0.75;
P0 = 5.78; 
H0 = 16.9;

% Create a grid of parameter values (increase 40 to a higher number for denser dots)
delta_r_vals = linspace(0.25, 0.5, 40);
log10_eps_vals = linspace(-1, 0, 40);

figure; hold on;

% Loop through all combinations of Delta_r and epsilon
for dr = delta_r_vals
    for log_eps = log10_eps_vals
        epsilon = 10^(log_eps);
        tspan = [-5/epsilon, 200]; % Extended time to allow system to settle

        [t, y] = ode45(@(t,y) plant_herbivore(t, y, r_minus, dr, epsilon), tspan, [P0, H0]);

        % Check if the system tipped (final Herbivore population < 1)
        H_final = y(end, 2);
        if H_final < 1
            plot(dr, log_eps, 'r.', 'MarkerSize', 8);
            drawnow; % Updates the plot in real-time as dots are calculated
        end
    end
end

xlabel('\Delta_r');
ylabel('log_{10} \epsilon');
title('The Tipping Region');
axis([0.25 0.5 -1 0]);
grid on; hold off;
