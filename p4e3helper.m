function [t, x] = p4e3helper(k_in, m_in, c_in)
global k m c 
k = k_in; 
m = m_in; 
c = c_in; 

tspan = linspace(0, 20000, 1000); % Extended time to let the populations settle
x0 = rand(2,1) * 0.4;  
options = odeset('RelTol', 1e-4, 'AbsTol', 1e-4);

[t,x] = ode45(@RMfun2, tspan, x0, options);

% NOTE: All figure() and plot() commands removed so the loop runs instantly
end

function dxdt = RMfun2(~, x)
global k m c 
attack = m*x(1)*x(2)/(1+x(1)); 
dxdt = [x(1)*(1-x(1)/k) - attack; -c*x(2) + attack];
end