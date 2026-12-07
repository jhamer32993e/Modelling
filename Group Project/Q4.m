% Simply run this file with GonzeRHSCts.m in the environment

% Parameters
tRange = [0 4800];
vsMin = 1.6; % fixed at 1.6
% Selection of vsMax values in the middle of the intervals: [2.1, 8], 
% [9.7, 10.7], [19,20] for parts a, b, c respectively
vsMax = [5, 10.2, 19.5];
% Initial conditions to get the required periodicity
y0 = [0.1, 0.1, 0.1; 0.1, 0.1, 0.1; 4, 1, 0.5];
% Desired periods, to plot vertical lines showing the period per vsMax
periods = [24,72,96]; 
% Number of peaks per period, per vsMax
peaks = [1, 3, 2];
% Tails chosen to display 10 periods at the end of the time interval, when
% the behaviour has settled
tails = [4560, 4080, 3840];
% show the difference in time between consecutive peaks of equal height up
% to these points, b and c take slightly longer to converge
convergence = [600, 1200, 1200];
QuestionLabels = {'Part A', 'Part B', 'Part C'};

% Loop over the three parts
for i = 1:3
    figure;
    % Solve the system
    [t, y]  = ode45(@(t,y) GonzeRHSCts(t, y, vsMin, vsMax(i)), tRange, y0(i,:), odeset("MaxStep", 0.5));

    % Subplot 1: Settled periodic behaviour after a long time period
    subplot(2,1,1);
    % Define the current tail we want to show
    tail = t > tails(i);
    vs_tail = vsMin + 0.5 * (vsMax(i) - vsMin) * (1 + sin(pi*t(tail)/12)); % compute the forcing for our plotted interval

    plot(t(tail), y(tail, 1), "-", LineWidth=1.2);
    hold on;
    plot(t(tail), vs_tail, "r:", LineWidth=1.5); % plot the forcing
    for x = tails(i):periods(i):4800
        xline(x, 'k--', 'HandleVisibility', 'off', LineWidth=1.2) % Plot vertical lines one period apart, with no label in legend
    end
    hold off;
    title(sprintf('vs_{max} = %.1f: ', vsMax(i)));
    xlabel("Time (h)");
    ylabel("mRNA (M)");
    legend('mRNA (M)', 'Forcing (v_s)');
    grid on;

    % Subplot 2: Convergence plot (Peak to peak interval vs time)
    subplot(2,1,2);
    % Put M on equally spaced time so peak detection is reliable
    % ode45 doesn't always take equal step sizes
    tp = (tRange(1):0.01:tRange(2));
    % Interpolate the value of M at each point in our equally spaced time
    Mp = interp1(t, y(:,1), tp, "spline");

    % Find the times the local maximums of M(t) are at
    locs = tp(islocalmax(Mp) & (Mp > 0.5)); % Filters out noise that would be counted as a peak
    currentLocs = locs(1:peaks(i):end); % Pick out every 1, 3, 2 peaks for each scenario as we have different numbers of peaks per period
    EstPeriod = diff(currentLocs); % Differences in time between each peak we are measuring from
    EndTime = currentLocs(2:end); % Plot each period at the time it ends
    % Note this makes the convergence not start from zero

    plot(EndTime, EstPeriod, "-", LineWidth=1.2) % plot the period against time
    hold on;
    yline(periods(i), "--", LineWidth=1.2) % plot a horizontal line to show where the plot should converge to
    hold off;
    xlim([0, convergence(i)]); %plot up to where the convergence has occurred
    
    legend("Current Period", "Target Period")
    xlabel("Time (t)")
    ylabel("Period of M (h)")
    title(sprintf('Convergence of Oscillation Period to %dh', periods(i)));
end