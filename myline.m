function myline(x1, y1, x2, y2)

t = linspace(0,1, 100);

x = x1+(x2-x1)*t;
y = y1+(y2-y1)*t;

plot(x, y)