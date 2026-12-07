r = 1;
k = 1;

WeakAlpha = 1;
StrongAlphaStable = 0.75; % alpha greater than 0.5
StrongAlphaUnstable = 0.25; % alpha less than 0.5

tspan = [0 150];

y0Weak = [0.1; 0.1];
y0Strong = [0.1; 0.1; 0.1];

odeWeak = @(t, Y) [r * Y(1) * (1 - Y(2)/k); WeakAlpha * (Y(1) - Y(2))];

odeStrongStable = @(t, Y) [r * Y(1) * (1 - Y(3)/k); 
    StrongAlphaStable * (Y(1) - Y(2)); 
    StrongAlphaStable * (Y(2) - Y(3))];

odeStrongUnstable = @(t, Y) [r * Y(1) * (1 - Y(3)/k); 
    StrongAlphaUnstable * (Y(1) - Y(2)); 
    StrongAlphaUnstable * (Y(2) - Y(3))];


[tw, yw] = ode45(odeWeak, tspan, y0Weak);
[tss, yss] = ode45(odeStrongStable, tspan, y0Strong);
[tsu, ysu] = ode45(odeStrongUnstable, tspan, y0Strong);

figure;
plot(tw, yw(:,1), 'b');
yline(k, 'r--', 'K');
title('Weak Delay (n=1)');
ylabel('x(t)');

figure;
plot(tss, yss(:,1), 'b');
yline(k, 'r--', 'K');
title('Strong Delay (n=2) - Stable');
ylabel('x(t)');

figure;
plot(tsu, ysu(:,1), 'b');
yline(k, 'r--', 'K');
title('Strong Delay (n=2) - Unstable ');
ylabel('x(t)');