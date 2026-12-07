% Exercise_3.m
% Gillespie simulation for A + B <-> C
clear; clc; close all;

% Fixed parameters of your choosing
rABC = 0.005; % Rate for A + B -> C
rCAB = 0.2;   % Rate for C -> A + B
NA_initial = 100; 
NB_initial = 100; 
NC_initial = 0;
T = 50; 

%% PART 1: Single Simulation Run
t = 0; NA = NA_initial; NB = NB_initial; NC = NC_initial;
times = t; NAs = NA; NBs = NB; NCs = NC;

while t < T
    a1 = rABC * NA * NB; % Dependent on BOTH N_A and N_B
    a2 = rCAB * NC;
    a0 = a1 + a2;
    
    if a0 == 0; break; end
    
    tau = -log(rand()) / a0;
    if t + tau > T; break; end
    
    t = t + tau;
    if rand() < a1 / a0
        % A + B -> C
        NA = NA - 1; NB = NB - 1; NC = NC + 1;
    else
        % C -> A + B
        NC = NC - 1; NA = NA + 1; NB = NB + 1;
    end
    
    times(end+1) = t; NAs(end+1) = NA; NBs(end+1) = NB; NCs(end+1) = NC;
end

figure('Name', 'Exercise 3: Single Simulation');
stairs(times, NAs, 'b', 'LineWidth', 1.5); hold on;
stairs(times, NBs, 'r--', 'LineWidth', 1.5); % Dashed to see overlap if NA=NB
stairs(times, NCs, 'g', 'LineWidth', 1.5);
xlabel('Time'); ylabel('Population');
legend('N_A', 'N_B', 'N_C');
title('Single Simulation: A + B \leftrightarrow C');
grid on;

%% PART 2: Looping Over Many Simulations for Histograms
num_sims = 1000;
final_NA = zeros(num_sims, 1);
final_NB = zeros(num_sims, 1);
final_NC = zeros(num_sims, 1);

for i = 1:num_sims
    t = 0; 
    NA = NA_initial; 
    NB = NB_initial; 
    NC = NC_initial;
    
    while t < T
        a1 = rABC * NA * NB;
        a2 = rCAB * NC;
        a0 = a1 + a2;
        
        if a0 == 0; break; end
        
        tau = -log(rand()) / a0;
        
        % Check if the next reaction exceeds the fixed end time T
        if t + tau > T
            break; 
        end
        
        t = t + tau;
        
        if rand() < a1 / a0
            NA = NA - 1; NB = NB - 1; NC = NC + 1;
        else
            NC = NC - 1; NA = NA + 1; NB = NB + 1;
        end
    end
    
    % Record final populations for this simulation
    final_NA(i) = NA;
    final_NB(i) = NB;
    final_NC(i) = NC;
end

% Plotting Histograms
figure('Name', 'Exercise 3: Histograms', 'Position', [100, 100, 1000, 300]);

subplot(1,3,1);
histogram(final_NA, 'FaceColor', 'b');
title('Final Population N_A');
xlabel('Population'); ylabel('Frequency');

subplot(1,3,2);
histogram(final_NB, 'FaceColor', 'r');
title('Final Population N_B');
xlabel('Population');

subplot(1,3,3);
histogram(final_NC, 'FaceColor', 'g');
title('Final Population N_C');
xlabel('Population');

sgtitle(sprintf('Final Populations at T=%d over %d Simulations', T, num_sims));