clc; clear; close all;

figure('Name', 'Lagrange Basis Functions', 'Position', [100, 100, 1200, 400]);
N_vals = [1, 2, 3];
colors = ['r', 'g', 'b', 'm'];

for idx = 1:3
    n = N_vals(idx);
    x_nodes = linspace(0, 1, n+1);
    subplot(1, 3, idx);
    hold on;
    x_eval = linspace(0, 1, 100);
    
    for i = 1:n+1
        y_nodes = zeros(1, n+1);
        y_nodes(i) = 1;
        y_eval = lagrange_interp(x_nodes, y_nodes, x_eval);
        plot(x_eval, y_eval, colors(i), 'LineWidth', 1.5);
    end
    
    title(sprintf('n = %d Basis Functions', n));
    grid on;
    axis([0 1 -0.5 1.5]);
end

x_eq = linspace(0, pi/2, 4);
y_eq = cos(x_eq);

x_cheb = (pi/4) + (pi/4) * cos((2*(0:3)+1)*pi/8);
y_cheb = cos(x_cheb);

x_plot = linspace(0, pi/2, 200);
y_true = cos(x_plot);
y_interp_eq = lagrange_interp(x_eq, y_eq, x_plot);
y_interp_cheb = lagrange_interp(x_cheb, y_cheb, x_plot);

figure('Name', 'Interpolation Comparison');
plot(x_plot, y_true, 'k-', 'LineWidth', 2); hold on;
plot(x_plot, y_interp_eq, 'b--', 'LineWidth', 1.5);
plot(x_plot, y_interp_cheb, 'r-.', 'LineWidth', 1.5);
plot(x_eq, y_eq, 'bo', 'MarkerSize', 6, 'MarkerFaceColor', 'b');
plot(x_cheb, y_cheb, 'rs', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
grid on;
title('cos(x) Interpolation: Equidistant vs Non-equidistant Nodes');
legend('f(x) = cos(x)', 'L_3(x) (Equidistant)', 'L_3(x) (Non-equidistant)', 'Location', 'southwest');

val_eq = lagrange_interp(x_eq, y_eq, 1);
val_cheb = lagrange_interp(x_cheb, y_cheb, 1);
true_val = cos(1);

fprintf('f(1) True Value:        %.4f\n', true_val);
fprintf('L3(1) Equidistant:      %.4f\n', val_eq);
fprintf('L3(1) Non-equidistant:  %.4f\n', val_cheb);