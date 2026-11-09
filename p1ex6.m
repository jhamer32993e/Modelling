fddash1 = centraldiff(@exp, -1, 1, 100);
fddash2 = centraldiff(@sin, -1, 1, 100);

x = linspace(-1, 1, 101);
x = x(2:end-1);

figure;

plot(x, abs(exp(x)-fddash1))

figure;
plot(x, abs(-sin(x)-fddash2))