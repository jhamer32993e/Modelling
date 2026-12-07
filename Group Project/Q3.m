% Simply run this file with GonzeRHSCts.m in the environment

tspan = [0 192]; % 192 hours, as in Gonze 2000
y0 = [0.1; 0.1; 0.1]; % positive initial conditions: M, FC, FN

%solve 
vsMin = 1.6;

vsMax1 = 2.25;
% solve, max step size so we don't overshoot any high frequency oscillations
[t1, y1] = ode45(@(t,y) GonzeRHSCts(t,y, vsMin, vsMax1), tspan, y0, odeset('MaxStep', 0.5));
vsSin1 = (vsMax1 + vsMin)/2 + (vsMax1 - vsMin)/2 * sin((pi/12)*t1);

vsMax2 = 3.1;
% solve
[t2, y2] = ode45(@(t,y) GonzeRHSCts(t,y, vsMin, vsMax2), tspan, y0, odeset('MaxStep', 0.5));
vsSin2 = (vsMax2 + vsMin)/2 + (vsMax2 - vsMin)/2 * sin((pi/12)*t2);

%plot
figure;
subplot(2,1,1);
hold on;
plot(t1, y1(:,1), "-")
plot(t1, vsSin1, "--")
hold off;
title('Piecewise Forcing (vsMax = 2.25)');
xlabel('Time (h)'); 
ylabel('M (nM)');
legend('mRNA (M)', 'Forcing (v_s)');
grid on;

subplot(2,1,2);
hold on;
plot(t2, y2(:,1), "-")
plot(t2, vsSin1, "--")
hold off;
title('Piecewise Forcing (vsMax = 3.1)');
xlabel('Time (h)'); 
ylabel('M (nM)');
legend('mRNA (M)', 'Forcing (v_s)');
grid on;