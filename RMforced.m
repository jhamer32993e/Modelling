%RMforced.m solves Rosenzweig-MacArthur model with time-dependent
%carying capacity
global k0 m c delta omega %declaring parameters k0,m,c as global
k0=1.4; %carrying capacity for prey k = k0 (1+delta*sin(omega*t)
m=3; %m - predator attack rate
c=0.1; %c - predator death rate
delta = 0.1; % amplitude of periodic forcing
omega=0.01; %frequency of forcing
tspan=[0 2000];
x0 = 0.1+rand(2,1)*0.4;  %random initial conditions
options = odeset('RelTol',1e-4,'AbsTol',1e-5); %requires the solver 
% to produce an accurate solution with prescribed 
% absolute and relative errors
[t,x] = ode45(@RMforcedfun,tspan,x0);
%%%%%%%%%%%%% figures %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure(1); clf;
plot(t,x(:,1),'b-',t,x(:,2),'r-');
grid;
title(['m = ',num2str(m),', c = ',num2str(c), ', k_0 = ',num2str(k0),...
    ', \delta = ',num2str(delta),', \omega = ',num2str(omega)]);
xlabel('t');
ylabel('x(t), y(t)');
legend('prey','predator');
figure(2); clf;
plot(x(:,1),x(:,2),'b-',x(1,1),x(1,2),'go',x(end,1),x(end,2),'ro');
grid;
title(['m = ',num2str(m),', c = ',num2str(c), ', k_0 = ',num2str(k0),...
    ', \delta = ',num2str(delta),', \omega = ',num2str(omega)]);
xlabel('x, prey');
ylabel('y, predator');
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

function dxdt = RMforcedfun(t,x)
% x(1) - prey population, x(2) - predator population
global k0 m c delta omega %declaring parameters k,m,c as global
%k0 - average carrying capacity
%m - predator attack rate
%c - predator death rate
%delta - amplitude of forcing
%omega - frequency of forcing
k=k0*(1+delta*sin(omega*t));
attack = m*x(1)*x(2)/(1+x(1)); 
dxdt = [x(1)*(1-x(1)/k) - attack; -c*x(2) + attack];
end
