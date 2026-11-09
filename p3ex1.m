global a b c d;

m = 2;

a = 0.1 + 0.1*rand(m, 1);
c = 0.1 + 0.1*rand(m, 1);
b = 0.25*rand(m,m);
d = 0.25*rand(m,m);

t = [0, 100];
X0 = rand(4,1);

[t, X_sol] = ode45(@lv, t, X0);

figure;
plot(t, X_sol)
xlabel("Time")
ylabel("Population Density")
title("Lotka-Volterra Dynamics for 2 predators and two prey")
legend('Prey 1 (N_1)', 'Prey 2 (N_2)', 'Predator 1 (P_1)', 'Predator 2 (P_2)');
