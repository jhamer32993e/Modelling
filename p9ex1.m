r = 2.4;
N = 20;

X = zeros(1, N+1);
X(1) = rand();

for n = 1:N
    X(n+1) = r*X(n) * (1 - X(n));
end

figure('Name', 'Exercise 1: Logistic Map');
plot(0:N, X, 'ro-', 'MarkerFaceColor', 'k', 'LineWidth', 1);
xlabel('i');
ylabel('x_i');
ylim([0, 1]);
title(sprintf('Iterations of the Logistic Map (r = %.2f)', r));
grid on;