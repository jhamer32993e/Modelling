% Parameters
rAB = 0.1;
rBA = 0.1;
NA = 1000;
NB = 0;
T = 100;

t = 0;
times = t;
NAs = NA;
NBs = NB;

%Gillespie
while t < T
    a1 = rAB * NA;
    a2 = rBA * NB;
    a0 = a1 + a2;

    if a0 == 0
        break;
    end

    tau = -log(rand()) / a0;

    if t + tau > T
        break;
    end

    t = t + tau;
    if rand() < a1 / a0
        NA = NA - 1;
        NB = NB + 1;
    else
        NA = NA + 1;
        NB = NB - 1;
    end

    times(end+1) = t;
    NAs(end+1) = NA;
    NBs(end+1) = NB;  
end

figure('Name', 'Exercise 1: A <-> B');
stairs(times, NAs, 'b'); 
hold on;
stairs(times, NBs, 'r');
xlabel('Time'); ylabel('Population');
legend('N_A', 'N_B');
title('Gillespie Simulation: A \leftrightarrow B');
grid on;