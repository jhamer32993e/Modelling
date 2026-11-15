betaA = 0.05;
tA = linspace(0, 4*pi/betaA, 2000);
Xa = sin(tA)+sin(betaA*tA);

betaB = 0.95;
tB = linspace(0, 4*pi/betaB, 2000);
Xb = sin(tB)+sin(betaB*tB);

betaC = 20;
tC = linspace(0,4*pi/betaC, 2000);
Xc = sin(tC)+sin(betaC*tC);

figure;
subplot(3,1,1);
plot(tA, Xa, "b-")
title("A")

subplot(3,1,2);
plot(tB, Xb, "g-")
title("B")

subplot(3,1,3);
plot(tC, Xc, "r-")
title("C")