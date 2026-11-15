n = 40;
c = 0.05;
numStable = 0;

for i = 1:10000
    A = randn(n);
    B = rand(n) < c;
    C = A.* B;
    for k = 1:n
        C(k,k)= -1;
    end

    eigenval = eig(C);
    realeig = real(eigenval);
    unstable = realeig > 0;
    if sum(unstable) == 0
        numStable = numStable + 1;
    end
    
end
fprintf('Probability of stability is: %f\n', numStable/10000);