global a b c d m;

m = 8;

a = 0.1 + 0.1*rand(m, 1);
c = 0.1 + 0.1*rand(m, 1);
b = 0.25*rand(m,m);
d = 0.25*rand(m,m);

N_Tilde = d \ c;
P_Tilde = b \ a;

beta = diag(N_Tilde) * b;
gamma = diag(P_Tilde) * d;

mbymzero = zeros(m,m);
A = [mbymzero, -beta; gamma, mbymzero];

eigenvalues = eig(A);
disp(eigenvalues)

maxreal = max(real(eigenvalues));

if maxreal < -1e-8
    fprintf('Result: The equilibrium is stable')
else
    fprintf('Result: The equilibrium is unstable')
end
