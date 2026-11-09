function J=RMjacobian(x, m, c, k) 
%computes Jacobian matrix of RM system
J=zeros(2,2);
J(1,1)=1-2*x(1)/k-m*x(2)/(1+x(1))^2;
J(1,2)=-m*x(1)/(1+x(1));
J(2,1)=m*x(2)/(1+x(1))^2;
J(2,2)=m*x(1)/(1+x(1))-c;
end