%RMscript.m solves Rosenzweig-MacArthur model
clear;
global k m c %declaring parameters k,m,c global
k=10; %k - carrying capacity for prey 
m=2; %m - predator attack rate
c=1; %c - predator death rate
tspan=[0 200];
x0 = rand(2,1)*0.4;  %random initial conditions
options = odeset('RelTol',1e-4,'AbsTol',1e-4);
[t,x] = ode45(@RMfun2,tspan,x0);
figure(1); clf;
plot(t,x(:,1),'b-',t,x(:,2),'r-');
grid;
title(['m = ',num2str(m),', c = ',num2str(c),', k = ',num2str(k)]);
xlabel('t');
ylabel('x(t), y(t)');
legend('prey population','predator population');
figure(2); clf;
plot(x(:,1),x(:,2),'b-',x(1,1),x(1,2),'go',x(end,1),x(end,2),'ro');
grid;
title(['m = ',num2str(m),', c = ',num2str(c),', k = ',num2str(k)]);
xlabel('x, prey');
ylabel('y, predator');
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function dxdt = RMfun2(t,x)
% x(1) - prey population, x(2) - predator population
global k m c %declaring parameters k,m,c global
% k - carrying capacity
%m - predator attack rate
%c - predator death rate
attack = m*x(1)*x(2)/(1+x(1)); 
dxdt = [x(1)*(1-x(1)/k) - attack; -c*x(2) + attack];
end