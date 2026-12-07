rAB = 0.05;
rBC = 0.1;
rCA = 0.2;
NA = 1000;
NB = 0;
NC = 0;
T = 100;

t = 0;
times = t;
NAs = NA;
NBs = NB;
NCs = NC;

while t < T
    a1 = rAB * NA;
    a2 = rBC * NB;
    a3 = rCA * NC;
    a0 = a1 + a2 + a3;

    if a0 == 0
        break;
    end

    tau = -log(rand()) / a0;

    if t + tau > T
        break;
    end

    t = t + tau;
    r = rand() * a0;
    if r < a1
        NA = NA - 1;
        NB = NB + 1;
    elseif r < a1 + a2
        NC = NC + 1;
        NB = NB - 1;
    else
        NC = NC -1;
        NA = NA +1;
    end

    times(end+1) = t;
    NAs(end+1) = NA;
    NBs(end+1) = NB;  
    NCs(end+1) = NC;
end

figure('Name', 'Exercise 2: A -> B -> C -> A');
stairs(times, NAs, 'b', 'LineWidth', 1.5); hold on;
stairs(times, NBs, 'r', 'LineWidth', 1.5);
stairs(times, NCs, 'g', 'LineWidth', 1.5);
xlabel('Time'); ylabel('Population');
legend('N_A', 'N_B', 'N_C');
title('Gillespie Simulation: A \rightarrow B \rightarrow C \rightarrow A');
grid on;