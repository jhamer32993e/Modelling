p = 0.4;
N = 100;
M = 10000;

R = rand(M,N);
X = ones(M,N);
X(R>p) = -1;

S = cumsum(X, 2);

myMean = mean(S);
myVar = var(S);

n = 1:N;
theoryMean = n * (2*p - 1);
theoryVar = 4 * n * p * (1 - p);

figure;
subplot(2,1,1);
plot(n, myMean, 'b.', n, theoryMean, "r-")
legend("Sample estimate", "Theoretical")
title("Expectation of S_n")

subplot(2,1,2);
plot(n, myVar, 'b.', n, theoryVar, 'r-');
legend('Sample estimate', 'Theoretical');
title('Variance of S_n');