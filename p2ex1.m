m = 2;
c = 1;
k_vals = [0.6, 2.5, 4.5];

for i = 1:length(k_vals)
    k = k_vals(i);
    fprintf('\nEquilibria for k = %.1f:\n', k);
    eqs = @(x) [x(1)*(1-x(1)/k)-m*x(1)*x(2)/(1+x(1));
        -c*x(2)+m*x(1)*x(2)/(1+x(1))];

    initial = [0, 0; k, 0; 1, 1];
    for j = 1:length(initial)
        sol = fsolve(eqs,initial(j,:), optimset('Display', 'off'));
        fprintf('Fixed point: (%.4f, %.4f)\n', sol(1), sol(2));
    end
end