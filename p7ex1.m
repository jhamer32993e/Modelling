r = 0.75;

g = @(P) (P.^2 .* exp(-0.025.*P)) ./ (P.^2 +100);
eq_to_solve = @(P) 0.4 .* exp(-0.025.*P) .* g(P) - 0.075;

options = optimoptions('fsolve', 'Display', 'off');
P1 = fsolve(eq_to_solve, 5, options);
P2 = fsolve(eq_to_solve, 30, options);

H1 = (r * P1 - 0.02 * P1^2) / g(P1);
H2 = (r * P2 - 0.02 * P2^2) / g(P2);

fprintf('Trivial Equilibria: (0, 0) and (%.2f, 0)\n', r/0.02);
fprintf('Coexistence Equilibrium 1: P = %.2f, H = %.2f\n', P1, H1);
fprintf('Coexistence Equilibrium 2: P = %.2f, H = %.2f\n', P2, H2);