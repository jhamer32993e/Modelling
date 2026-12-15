N = 1000;

R = linspace(0, 4, 2000);
X = zeros(500, length(R));

for j = 1:length(R)
    r = R(j);
    x = rand();

    for n = 1:N
        x = r * x * (1 - x);

        if n > 500
            X(n-500, j) = x;
        end

    end

end

figure('Name', 'Exercise 2: Logistic Map Orbit Diagram');
plot(R, X, 'r.', 'MarkerSize', 1);
xlabel('r');
ylabel('x');
xlim([0, 4]);
ylim([0, 1]);
title('Orbit Diagram for the Logistic Map');
grid on;