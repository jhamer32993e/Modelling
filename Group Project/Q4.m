tspan = [0 4800];
vsMin = 1.6;

% Part A: Period of 24h for vsmax in [2.1, 8]
figure;

vsmax24 = [3, 5, 7];
y0 = [0.1, 0.1, 0.1];
for i = 1:3
    [tA, yA] = ode45(@(t,y) GonzeRHSCts(t,y, vsMin, vsmax24(i)), tspan, y0, odeset('MaxStep', 0.5));
    tailA = tA > 4560;

    subplot(3,1,i);
    plot(tA(tailA), yA(tailA, 1))
    hold on;
    
    for x = 4560:24:4800
        xline(x, "r--")
    end
    hold off;

    title(sprintf('vs_{max} = %.1f: ', vsmax24(i)));
    xlabel('Time (h)'); 
    ylabel('mRNA (M)');
    grid on;
end

% Part B: Period of 72h for vsmax in [9.7, 10.7]
figure; 
vsmax72 = [9.7, 10.2, 10.7];
y0 = [0.1, 0.1, 0.1; 0.1, 0.1, 0.1; 5,5,5];
for i = 1:3
    currenty0 = y0(i, :);
    [tA, yA] = ode45(@(t,y) GonzeRHSCts(t,y, vsMin, vsmax72(i)), tspan, currenty0, odeset('MaxStep', 0.5));
    tailA = tA > 4080;

    subplot(3,1,i);
    plot(tA(tailA), yA(tailA, 1))
    hold on;

    for x = 4080:72:4800
        xline(x, "r--")
    end
    hold off;

    title(sprintf('vs_{max} = %.1f: ', vsmax72(i)));
    xlabel('Time (h)'); 
    ylabel('mRNA (M)');
    grid on;
end

% Part C: Period of 96h for vsmax in [19,20]
figure; 
vsmax96 = [19, 19.5, 20];
y0 = [4,1,0.5];
for i = 1:3
    [tA, yA] = ode45(@(t,y) GonzeRHSCts(t,y, vsMin, vsmax96(i)), tspan, y0, odeset('MaxStep', 0.5));
    tailA = tA > 3840;

    subplot(3,1,i);
    plot(tA(tailA), yA(tailA, 1))
    hold on;

    for x = 3840:96:4800
        xline(x, "r--")
    end
    hold off;

    title(sprintf('vs_{max} = %.1f: ', vsmax96(i)));
    xlabel('Time (h)'); 
    ylabel('mRNA (M)');
    grid on;
end