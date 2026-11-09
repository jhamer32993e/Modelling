global a b c d m;

m = 8;

a = 0.1 + 0.1*rand(m, 1);
c = 0.1 + 0.1*rand(m, 1);
b = 0.25*rand(m,m);
d = 0.25*rand(m,m);

t = [0, 100];
X0 = rand(2*m,1);

[t, X_sol] = ode45(@lv, t, X0);

figure;
plot(t, X_sol)
xlabel("Time")
ylabel("Population Density")
title('Lotka-Volterra Dynamics for m=', m)
