r = 1.5;
k = 100;
StableTau = 0.2;
UnstableTau = 1.5;

ddefun = @(t, x, z) r * x * (1 - z/k);
% z ~ x(t-tau)
tspan = [0 30];

StableSol = dde23(ddefun, StableTau, 10, tspan);
UnstableSol = dde23(ddefun, UnstableTau, 10, tspan);

figure;
hold on;
plot(StableSol.x, StableSol.y)
plot(UnstableSol.x, UnstableSol.y)
legend("Stable", "Unstable")
xlabel("Time")
ylabel("Population x(t)")

