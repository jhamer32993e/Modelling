%BPATH2  Brownian path simulation
T = 1; N = 500; dt = T/N; M = 10;
t = linspace(0, T, N+1);
dW = sqrt(dt)*randn(M,N);
W = [zeros(M,1), cumsum(dW, 2)]; % cumulative sum
figure;
plot(t,W,'r-')
xlabel('t')
ylabel('W(t)')