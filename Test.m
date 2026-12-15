clear; clc; close all;

%% Parameters (Welsh speakers)
BetaBI = 0.051;
BetaIP = 0.0969;
r = 1 / 70;
alpha = 0.47;

Tspan = [1991, 3000];
options = odeset('RelTol', 1e-6, 'AbsTol', 1e-8);
fopts = optimoptions('fsolve', 'Display', 'off');

%% Part 1: Fixed Points & Stability for Welsh Parameters
I_star_w = (1 - alpha) * r / BetaIP;
eq_P_w = @(P) BetaBI * (1 - I_star_w - P) * P - BetaIP * I_star_w * P - r * I_star_w;
P_minus_w = fsolve(eq_P_w, 1e-4, fopts);
P_plus_w  = fsolve(eq_P_w, 1, fopts);

fps = [0, 0;
       I_star_w, P_minus_w;
       I_star_w, P_plus_w];

fprintf('--- Equilibria for Welsh Parameters (beta_IP = %.4f) ---\n', BetaIP);
for j = 1:size(fps, 1)
    fp = fps(j, :);
    eigenvals = eig(LangJacobian(fp, BetaBI, BetaIP, alpha, r));
    fprintf('(I*, P*) = (%.4f, %.4f) | eig = %.5f, %.5f\n', ...
        fp(1), fp(2), real(eigenvals(1)), real(eigenvals(2)));
end

% Range of feasible initial conditions [I0, P0] with I0 + P0 <= 1
ICs = [0.07, 0.11;   % Welsh 1991 (revitalization)
       0.05, 0.30;   % High P, low I (revitalization)
       0.30, 0.50;   % High P, moderate I (revitalization)
       0.30, 0.05;   % Moderate I, low P (revitalization)
       0.75, 0.05;   % High I, low P (revitalization)
       0.02, 0.02;   % Low I and P (extinction)
       0.15, 0.01;   % Moderate I, very low P (extinction)
       0.30, 0.005]; % Larger I, very low P (extinction)

%% Part 2: Saddle-Node Bifurcation Sweep in beta_IP
sn_eq = @(bIP) BetaBI * (1 - (1 - alpha) * r / bIP) - (1 - alpha) * r ...
               - 2 * sqrt(BetaBI * r * (1 - alpha) * r / bIP);
BetaIP_SN = fsolve(sn_eq, 0.03, fopts);
I_SN = (1 - alpha) * r / BetaIP_SN;
P_SN = (BetaBI * (1 - I_SN) - (1 - alpha) * r) / (2 * BetaBI);

fprintf('\nSaddle-node bifurcation: beta_IP_SN = %.5f at (I*, P*) = (%.4f, %.4f)\n', ...
    BetaIP_SN, I_SN, P_SN);

BetaIP_vals = linspace(0.005, 0.2, 200);
bIP_pos = [];
P_upper = [];
P_lower = [];

for j = 1:length(BetaIP_vals)
    bIP = BetaIP_vals(j);
    I_star = (1 - alpha) * r / bIP;
    eq_P = @(P) BetaBI * (1 - I_star - P) * P - bIP * I_star * P - r * I_star;
    P_mid = (BetaBI * (1 - I_star) - (1 - alpha) * r) / (2 * BetaBI);

    if P_mid > 0 && eq_P(P_mid) >= 0
        P_low  = fsolve(eq_P, 1e-4, fopts);
        P_high = fsolve(eq_P, 1, fopts);
        bIP_pos(end+1) = bIP;
        P_upper(end+1) = P_high;
        P_lower(end+1) = P_low;
    end
end

%% Single 1x3 Summary Figure for Report
figure('Name', 'Q1 Summary Figure', 'Position', [100, 100, 1200, 360]);

% (a) Time series of P(t) up to year 3000
subplot(1, 3, 1); hold on;
shownRev = false; shownExt = false;
for i = 1:size(ICs, 1)
    [t, y] = ode45(@(t, y) LangRHS(t, y, BetaBI, BetaIP, alpha, r), Tspan, ICs(i, :)', options);
    if i == 1
        plot(t, y(:, 2), 'k-', 'LineWidth', 1.8, 'DisplayName', 'Welsh 1991');
    elseif y(end, 2) > 0.1
        if ~shownRev
            plot(t, y(:, 2), 'b--', 'LineWidth', 1.1, 'DisplayName', 'Revitalization');
            shownRev = true;
        else
            plot(t, y(:, 2), 'b--', 'LineWidth', 1.1, 'HandleVisibility', 'off');
        end
    else
        if ~shownExt
            plot(t, y(:, 2), 'r:', 'LineWidth', 1.3, 'DisplayName', 'Extinction');
            shownExt = true;
        else
            plot(t, y(:, 2), 'r:', 'LineWidth', 1.3, 'HandleVisibility', 'off');
        end
    end
end
yline(P_plus_w, 'b:', 'HandleVisibility', 'off');
hold off;
xlim(Tspan); ylim([0, 1]);
xlabel('Year'); ylabel('Proficient fraction P(t)');
title('(a) Dynamics to Year 3000');
legend('Location', 'east'); grid on;

% (b) Phase plane (I, P)
subplot(1, 3, 2); hold on;
plot([0, 1], [1, 0], 'k--', 'HandleVisibility', 'off');
for i = 1:size(ICs, 1)
    [~, y] = ode45(@(t, y) LangRHS(t, y, BetaBI, BetaIP, alpha, r), Tspan, ICs(i, :)', options);
    if i == 1
        plot(y(:, 1), y(:, 2), 'k-', 'LineWidth', 1.8, 'DisplayName', 'Welsh 1991');
        plot(y(1, 1), y(1, 2), 'k*', 'MarkerSize', 7, 'HandleVisibility', 'off');
    elseif y(end, 2) > 0.1
        plot(y(:, 1), y(:, 2), 'b-', 'LineWidth', 1.1, 'HandleVisibility', 'off');
        plot(y(1, 1), y(1, 2), 'go', 'MarkerSize', 4, 'HandleVisibility', 'off');
    else
        plot(y(:, 1), y(:, 2), 'r-', 'LineWidth', 1.1, 'HandleVisibility', 'off');
        plot(y(1, 1), y(1, 2), 'go', 'MarkerSize', 4, 'HandleVisibility', 'off');
    end
end
plot([0, I_star_w], [0, P_plus_w], 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6, ...
    'DisplayName', 'Stable node');
plot(I_star_w, P_minus_w, 'ro', 'MarkerFaceColor', 'w', 'MarkerSize', 6, 'LineWidth', 1.4, ...
    'DisplayName', 'Saddle');
hold off;
xlim([0, 1]); ylim([0, 1]);
xlabel('Independent (I)'); ylabel('Proficient (P)');
title('(b) Phase Plane (Welsh)');
legend('Location', 'northeast'); grid on;

% (c) Bifurcation diagram in beta_IP
subplot(1, 3, 3); hold on;
plot(BetaIP_vals, zeros(size(BetaIP_vals)), 'b-', 'LineWidth', 1.6, 'DisplayName', 'Stable (P*)');
plot(bIP_pos, P_upper, 'b-', 'LineWidth', 1.6, 'HandleVisibility', 'off');
plot(bIP_pos, P_lower, 'r--', 'LineWidth', 1.6, 'DisplayName', 'Unstable saddle');
plot(BetaIP_SN, P_SN, 'ko', 'MarkerFaceColor', 'y', 'MarkerSize', 7, ...
    'DisplayName', sprintf('SN (%.4f)', BetaIP_SN));
xline(BetaIP, 'g--', 'LineWidth', 1.2, 'DisplayName', 'Welsh \beta_{IP}');
hold off;
xlim([0, 0.2]); ylim([-0.03, 0.9]);
xlabel('\beta_{IP} (yr^{-1})'); ylabel('Equilibrium P*');
title('(c) Saddle-Node Bifurcation');
legend('Location', 'east'); grid on;

%% Local Functions
function dydt = LangRHS(~, y, BetaBI, BetaIP, alpha, r)
    I = y(1); P = y(2);
    dIdt = BetaBI * (1 - I - P) * P - BetaIP * I * P - r * I;
    dPdt = alpha * r * P + BetaIP * I * P - r * P;
    dydt = [dIdt; dPdt];
end

function J = LangJacobian(x, BetaBI, BetaIP, alpha, r)
    I = x(1); P = x(2);
    J = zeros(2, 2);
    J(1, 1) = -(BetaBI + BetaIP) * P - r;
    J(1, 2) = BetaBI * (1 - I - 2 * P) - BetaIP * I;
    J(2, 1) = BetaIP * P;
    J(2, 2) = alpha * r + BetaIP * I - r;
end