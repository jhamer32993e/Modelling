% Parameters
BetaBI = 0.051;
BetaIP = 0.0969;
r = 1 / 70;
alpha = 0.47;

Tspan = [1991, 3000];

options = odeset("RelTol",1e-6, "AbsTol", 1e-8);
fopts = optimoptions('fsolve', 'Display', 'off');

%Equations
