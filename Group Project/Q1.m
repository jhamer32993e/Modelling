% Simply run this file with GonzeRHS.m in the environment

tspan = [0 192]; % 192 hours, as in Gonze 2000
y0 = [0.1; 0.1; 0.1]; % positive initial conditions: M, FC, FN

light = 2.2; % vs for constant light
[tlight, ylight] = ode45(@(t,y) GonzeRHS(t, y, light), tspan, y0); % solve system
% @ to define an anonymous function

dark = 1.6; % vs for constant dark
[tdark, ydark] = ode45(@(t,y) GonzeRHS(t, y, dark), tspan, y0); % solve system

figure; % make a figure

subplot(2,1,1); % 2x1 grid of plots, this is the first (top) plot
plot(tlight, ylight(:,1), "-") %plot M against time
title("Constant Light (vs=2.2)")
xlabel("Time (h)")
ylabel("M (nM)")
grid on;

subplot(2,1,2); % second (bottom plot)
plot(tdark, ydark(:,1), "-")
title("Constant Dark (vs=1.6)")
xlabel("Time (h)")
ylabel("M (nM)")
grid on;