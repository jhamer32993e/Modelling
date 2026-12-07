% Exercise 3: Find the critical rate epsilon for onset of tipping
r_minus = 0.75;
delta_r = 0.5;
P0 = 5.78; 
H0 = 16.9; 

% Test 15 logarithmically spaced values between 10^-1 and 10^0
eps_test_vals = logspace(-1, 0, 15);

fprintf('Testing intermediate values of epsilon for Delta_r = 0.5:\n');
fprintf('--------------------------------------------------------\n');

for epsilon = eps_test_vals
    tspan = [-5/epsilon, 200]; % Extended time to allow system to settle
    [t, y] = ode45(@(t,y) plant_herbivore(t, y, r_minus, delta_r, epsilon), tspan, [P0, H0]);

    H_final = y(end, 2);

    if H_final < 1
        fprintf('epsilon = %7.4f : TIPPED to Plant-only (H_final = %5.2f)\n', epsilon, H_final);
    else
        fprintf('epsilon = %7.4f : TRACKED Coexistence  (H_final = %5.2f)\n', epsilon, H_final);
    end
end
