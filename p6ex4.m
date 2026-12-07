global a b c d

a = 0.05;
b = 0.2;
c = 0.15;
d = 0.1;
epsilon = 0.05;

T = 100;
N = 500;
dt = T/N;
t = (0:N)*dt;

x = zeros(2, N+1);
x(:, 1) = [d/c;a/b];
f = zeros(2,1);

for k=1:N
    f = LV_fun(x(:,k));
    dW = sqrt(dt) * randn;

    x(1, k+1)=x(1, k)+dt*f(1)+epsilon*x(1, k)*dW;
    x(2, k+1) = x(2, k) + dt*f(2);
end

figure;
subplot(2,1,1);
plot(t, x(1,:), "b", t, x(2,:), "r")
grid; 
title('SLV system (Multiplicative Noise)');
xlabel('t'); legend('prey','predator');

subplot(2,1,2);
plot(x(1,:),x(2,:),'b');
grid; title('Phase Portrait');
xlabel('prey'); ylabel('predator');

function dxdt = LV_fun(x)
global a b c d; 
dxdt = [a*x(1) - b*x(1)*x(2); c*x(2)*x(1)-d*x(2)];
end