clear; clc;
rng(42); % Fix random seed for reproducible results

m = 3;
c = 0.1;
delta = 0; % No sinusoidal forcing for Q3
omega = 0;
T_total = 2000;

% Test 3 seasonal durations: (a) very short, (b) similar to natural period, (c) very long
tau_list = [2, 40, 250]; 
options = odeset('RelTol', 1e-4, 'AbsTol', 1e-5);

figure('Position', [100, 100, 800, 800]);

for i = 1:3
    tau = tau_list(i);
    num_seasons = ceil(T_total / tau);

    t_total = [];
    x_total = [];
    k_trace = [];

    x_curr = [0.2; 0.2]; % Initial populations

    for s = 1:num_seasons
        t_start = (s - 1) * tau;
        t_end   = min(s * tau, T_total);

        % Draw random k from Uniform[0.8, 1.2]
        k_val = 0.8 + 0.4 * rand(); 

        [t_seg, x_seg] = ode45(@(t,x) RMstochasticfun(t, x, k_val, m, c), [t_start, t_end], x_curr, options);

        % Append data for plotting (ignoring the very last point to avoid duplicates)
        t_total = [t_total; t_seg(1:end-1)];
        x_total = [x_total; x_seg(1:end-1, :)];
        k_trace = [k_trace; repmat(k_val, length(t_seg)-1, 1)];

        % Update initial condition for the next season
        x_curr = x_seg(end, :)';
    end

    % Plot the final 1000 time units
    tail = t_total > 0;

    subplot(3, 1, i);
    plot(t_total(tail), x_total(tail, 1), 'b-', 'LineWidth', 1.2); hold on;
    plot(t_total(tail), x_total(tail, 2), 'r-', 'LineWidth', 1.2);
    plot(t_total(tail), k_trace(tail), 'g--', 'LineWidth', 1.0); hold off;

    title(sprintf('Stochastic Forcing: \\tau = %d', tau));
    xlabel('Time (t)'); ylabel('Population');
    legend('Prey x_1', 'Predator x_2', 'k(t)', 'Location', 'northeast');
    grid on;
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function dxdt = RMstochasticfun(~, x, k, m, c)
% Notice k is passed directly, no delta or omega needed
attack = m * x(1) * x(2) / (1 + x(1)); 
dxdt = [x(1) * (1 - x(1)/k) - attack; -c * x(2) + attack];
end