function dydt = plant_herbivore(t, y, r_minus, delta_r, epsilon)
% y(1) = P (Plants), y(2) = H (Herbivores)
P = y(1);
H = y(2);

% Time-dependent r(t)
r = r_minus + (delta_r / 2) * (tanh(epsilon * t) + 1);

% The function g(P)
g = (P^2 * exp(-0.025 * P)) / (P^2 + 100);

% The ODEs
dP = r*P - 0.02*P^2 - H*g;
dH = (0.4 * exp(-0.025 * P) * g - 0.075) * H;

dydt = [dP; dH];
end