p = 0.4;
N = 100;
M = 10000;

R = rand(M,N);
X = ones(M,N);
X(R>p) = -1;

S = cumsum(X, 2);

S100 = S(:,end);
k = -100:2:100;
MyProb = zeros(size(k));
TheoryProb = zeros(size(k));

for i = 1:length(k)
    ki = k(i);
    r = (100 + ki) / 2;

    MyProb(i) = sum(S100 == ki) / M;
    TheoryProb(i) = nchoosek(100, r) *p^r * (1-p)^(100-r);
end

figure;
plot(k, MyProb, "bo", k, TheoryProb, "r*");
legend('Sample Estimate', 'Theoretical');
title('Probability P(S_{100} = k)');
xlabel('k'); ylabel('Probability');