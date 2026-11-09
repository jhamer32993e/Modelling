function dXdt = lv(t, X);
    global a b c d m;
    N = X(1:m);
    P = X(m+1:2*m);

    dNdt = N .* (a - b * P);
    dPdt = P .* (-c + d * N);

    dXdt = [dNdt; dPdt];
end