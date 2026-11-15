n = [10, 50, 100];
c = [0.05, 0.1, 0.5];

for i = 1:length(n)
    for j = 1:length(c)
        nval = n(i);
        cval = c(j);
        may = nval*cval;

        A = randn(nval);
        B = rand(nval) < cval; 
        C = A .* B;

        for k = 1:nval
            C(k,k)= -1;
        end

        eigenvalues = eig(C);

        figure;
        plot(real(eigenvalues), imag(eigenvalues), 'b.', 'MarkerSize', 10);
        axis equal;
        axis([-12 12 -12 12]);
        hold on;

        xline(0, 'r--'); 
        grid on;

        if may < 1
            predicted_stability = 'Stable';
        else
            predicted_stability = 'Unstable';
        end

        title(predicted_stability)
        xlabel('Real Part');
        ylabel('Imaginary Part');

    end
end