function df = centraldiff(f, a, b, N)
x = linspace(a, b, N+1);
h = (x(2)-x(1))^2;

y = f(x);
df = (y(3:end) - 2 * y(2:end-1) + y(1:end-2)) / h;

