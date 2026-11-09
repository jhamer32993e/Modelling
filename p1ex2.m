t = linspace(1,10,10);

y1 = t .* cos(t);
y2 = (t .^ 2) .* exp(-t);

disp(y1)
disp(y2)