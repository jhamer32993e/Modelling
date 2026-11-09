m = 2;
c = 1;

lower = c/(m-c);
upper = (m+c)/(m-c);

coex = [2.5, 1, 0.6; 4.5, 1, 0.7778];

for i = 1:size(coex, 1)
    k = coex(i,1);
    fp = [coex(i,2), coex(i,3)];

    fprintf('\n--- Analyzing Co-existence Eq for k = %.1f ---\n', k);
    fprintf('Equilibrium point: (%.4f, %.4f)\n', fp(1), fp(2));

    J = RMjacobian(fp, m, c, k);
    eigenvals = eig(J);
    fprintf('Eigenvalues: %.4f + %.4fi,  %.4f + %.4fi\n', ...
        real(eigenvals(1)), imag(eigenvals(1)), ...
        real(eigenvals(2)), imag(eigenvals(2)));

    % Assess numerical stability
    if max(real(eigenvals)) < 0
        fprintf('Numerical Result: Stable\n');
    else
        fprintf('Numerical Result: Unstable\n');
    end

    % Verify against the theoretical boundaries[cite: 2]
    if k > lower && k <= upper
        fprintf('Analytical Expectation: Stable\n');
    elseif k > upper
        fprintf('Analytical Expectation: Unstable\n');
    end
end
