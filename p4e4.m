c = 0.1;
n = 10000;
numStable = 0;
m = 1 + 2*rand(n,1);
k = 0.6 + 0.7*rand(n,1);

parfor i = 1:n
    [t, x] = p4e3helper(k(i), m(i), c);

    tail_idx = round(0.8 * length(t));
    prey_tail = x(tail_idx:end, 1);

    % If the max and min of the tail are effectively identical, it is a stable fixed point
    if (max(prey_tail) - min(prey_tail)) < 1e-2
        numStable = numStable + 1;
    end
end

fprintf('Probability of a stable fixed point: %.4f\n', numStable / n);
