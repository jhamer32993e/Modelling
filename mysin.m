function[series] = mysin(x)
%sin taylor series
x = mod(x,2*pi);
err = 10^(-10);
series = 0;
for i=0:1000
    R = abs(x^(2*i+3)/(factorial(2*i +3)));
    if R < err
        break;
    elseif R >= err
        series = series + (-1)^(i)*x^(2*i+1)/factorial((2*i+1));
    elseif i == 1000
        error("Cannot reach required accuracy with 1000 terms")
    end
end