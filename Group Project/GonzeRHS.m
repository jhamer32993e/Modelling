function dydt = GonzeRHS(~, y, vs) % ~ will be time but used ~ to avoid an unused variable error
    % Evaluates the RHS of equations 1a-1c from Gonze and Goldbeter

    % Parameter values from Figure 2 Caption
    n  = 4;     
    vm = 0.505; % Maximum rate of frq mRNA degradation (nM/h)
    vd = 1.4;   % Maximum rate of FRQ degradation (nM/h)
    ks = 0.5;   % Rate of FRQ synthesis (1/h)
    k1 = 0.5;   % Transport into nucleus (1/h)
    k2 = 0.6;   % Transport out of nucleus (1/h)
    km = 0.5;   % Michaelis constant for mRNA degradation (nM)
    kd = 0.13;  % Michaelis constant for FRQ degradation (nM)
    KI = 1;     % Threshold constant (nM)

    % defining our variables
    M = y(1); % FRQ mRNA concentration
    FC = y(2); % cytosolic FRQ protein concentration
    FN = y(3); % nuclear FRQ protein concentration

    % Model equations 1a-1c
    dMdt = vs * (KI^n)/(KI^n + FN^n) - vm * M/(km + M);
    dFCdt = ks * M - vd * FC/(kd + FC) - k1 * FC + k2 * FN;
    dFNdt = k1 * FC - k2 * FN;

    dydt = [dMdt; dFCdt; dFNdt]; % output as column vector for ode45
end