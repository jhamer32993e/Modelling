% Simply run this file with GonzeRHSPiecewise.m in the environment

tspan = [0 192]; % 192 hours, as in Gonze 2000
y0 = [0.1; 0.1; 0.1]; % positive initial conditions: M, FC, FN

vsMin = 1.6; % min vs

vsMax1 = 2.25; % max vs
% solve, with a max step size defined so we dont miss any of the high
% frequency oscillations
[t1, y1] = ode45(@(t,y) GonzeRHSPiecewise(t,y, vsMin, vsMax1), tspan, y0, odeset('MaxStep', 0.5)); 
vsSqWave1 = vsMin + (vsMax1 - vsMin) * (mod(t1, 24) <= 12); % vs over time

vsMax2 = 3.1; % new max vs
%solve
[t2, y2] = ode45(@(t,y) GonzeRHSPiecewise(t,y, vsMin, vsMax2), tspan, y0, odeset('MaxStep', 0.5)); 
vsSqWave2 = vsMin + (vsMax2 - vsMin) * (mod(t2, 24) <= 12); % new vs over time

%Plot the functions
figure;
subplot(2,1,1);
hold on;
plot(t1, y1(:,1), "-")
plot(t1, vsSqWave1, "--")
hold off;
title('Piecewise Forcing (vsMax = 2.25)');
xlabel('Time (h)'); 
ylabel('M (nM)');
legend('mRNA (M)', 'Forcing (v_s)');
grid on;

subplot(2,1,2);
hold on;
plot(t2, y2(:,1), "-")
plot(t2, vsSqWave2, "--")
hold off;
title('Piecewise Forcing (vsMax = 3.1)');
xlabel('Time (h)'); 
ylabel('M (nM)');
legend('mRNA (M)', 'Forcing (v_s)');
grid on;