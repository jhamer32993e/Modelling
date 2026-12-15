N = 1000;

R = linspace(0.01, 4, 2000);
lambda = zeros(size(R));

for j = 1:length(R)
    r = R(j);
    x = rand();

    lSum = 0;
    for i = 0:N
        deriv = abs(r * (1 - 2 * x));
        if deriv > 0
            lSum = lSum + log(deriv);
        else
            lSum = -Inf;
            break;
        end

        x = r * x * (1 - x);

    end
    lambda(j) = lSum / (N + 1);

end

figure('Name', 'Exercise 4: Lyapunov Exponent');
plot(R, lambda, 'b', 'LineWidth', 1); hold on;
yline(0, 'r--', 'LineWidth', 1.2);
xlabel('r');
ylabel('\lambda');
xlim([0, 4]);
ylim([-3, 1]);
title('Lyapunov Exponent for the Logistic Map');
grid on;