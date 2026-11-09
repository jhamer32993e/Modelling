function y = mysin2(x)

y = x;
for n = 1:1000
    if abs(x)^(2*n+1)/factorial(2*n+1) >= 10^(-4)
        y = y + (-1)^(n)*(x^(2*n+1))/factorial(2*n+1);
    else
        break
    end
end
