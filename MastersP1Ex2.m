a = 1;
t = linspace(0, 15, 1000);

% Gamma distributions for n = 1, 2, 3, 4
G1 = a .* exp(-a.*t);
G2 = a^2 .* t .* exp(-a.*t);
G3 = a^3 .* t.^2 .* exp(-a.*t) / 2;
G4 = a^4 .* t.^3 .* exp(-a.*t) / 6;

figure;
hold on;
plot(t, G1, "r-")
plot(t, G2, "g-")
plot(t, G3, "b-")
plot(t, G4, "m-")
legend("n=1", "n=2", "n-3", "n=4")