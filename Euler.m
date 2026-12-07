%solves LV system
% x(1) - prey populations (x)
% x(2) - predator populations (y)
global a b c d %LV parameters 
a=0.05;
b=0.2;
c=0.15;
d=0.1;

T=100;
N=500;
dt=T/N; %time-step for Euler
t=(0:N)*dt;

x=zeros(2,N+1);
x(:,1)=[d/c;a/b]; %initial condition (at coexistence equilibrium)
f=zeros(2,1);
for k=1:N  %Euler
    f=LV_fun(x(:,k));
    x(1,k+1)=x(1,k)+ dt*f(1);
    x(2,k+1)=x(2,k)+ dt*f(2);
end
%%%%%%%%%%%%%%%% Plotting the solution %%%%%%%%%%%%%%
figure(1); clf;
subplot(2,1,1);
plot(t,x(1,:),'b',t,x(2,:),'r');
grid;
title('Euler method for LV system');
xlabel('t');
legend('prey','predator');
subplot(2,1,2);
plot(x(1,:),x(2,:),'b');
grid;
title('Euler method for LV system');
xlabel('prey');
ylabel('predator');
%%%%%%%%%%%%%%%
function dxdt = LV_fun(x)
% x(1) - prey populations (x)
% x(2) - predator populations (y)
global a b c d; %LV parameters 
dxdt = zeros(2,1); 
dxdt = [a*x(1) - b*x(1)*x(2); c*x(2)*x(1)-d*x(2)];
end
