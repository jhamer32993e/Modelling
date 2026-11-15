clear; clc;
k0 = 1.4;
m = 3;
c = 0.1;
delta = 0; % 0 for unforced system
omega = 0; % must define omega
tspan = [0 2000];
x0 = 0.1 + rand(2,1)*0.4;
options = odeset('RelTol', 1e-4, 'AbsTol', 1e-5, 'MaxStep', 0.5);

[tu, xu] = ode45(@(t,x) RMforcedfun(t, x, k0, m, c, delta, omega), tspan, x0, options);

% Find peaks using basic built-in MATLAB (no toolboxes needed)
tailu = tu > 1000;
t_tail = tu(tailu);
x_tail = xu(tailu, 1);

locs = t_tail(islocalmax(x_tail)); % Built-in MATLAB function to find peak times
omega_0 = 2 * pi / mean(diff(locs));
fprintf('Natural frequency of unforced system: omega_0 = %.4f\n', omega_0);

delta = 0.1;
omega_list = [0.01, omega_0, 2.0];

for i = 1:3
    omega = omega_list(i);
    [t, x] = ode45(@(t,x) RMforcedfun(t, x, k0, m, c, delta, omega), tspan, x0, options);

    % Plot the last 500 time units so transients have decayed
    tail = t > 1500;
    k_t = k0 * (1 + delta * sin(omega * t(tail)));

    subplot(3, 1, i);
    plot(t(tail), x(tail, 1), 'b-', 'LineWidth', 1.2); hold on;
    plot(t(tail), x(tail, 2), 'r-', 'LineWidth', 1.2);
    plot(t(tail), k_t, 'k--', 'LineWidth', 1.0); hold off;

    title(sprintf('\\Omega = %.3f', omega));
    xlabel('Time (t)'); ylabel('Population');
    legend('Prey x_1', 'Predator x_2', 'k(t)', 'Location', 'northeast');
    grid on;
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function dxdt = RMforcedfun(t, x, k0, m, c, delta, omega)
k = k0*(1+delta*sin(omega*t));
attack = m*x(1)*x(2)/(1+x(1)); 
dxdt = [x(1)*(1-x(1)/k) - attack; -c*x(2) + attack];
end