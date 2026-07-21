clc; clear; close all;

f_runge = @(x) 1 ./ (1 + x.^2);
x_plot1 = linspace(-5, 5, 500);
y_true = f_runge(x_plot1);

figure('Name', 'Runge Phenomenon', 'Position', [100, 100, 800, 500]);
plot(x_plot1, y_true, 'k-', 'LineWidth', 2);
hold on;

N_vals = [2, 4, 6, 8, 10];
colors = ['r', 'g', 'b', 'm', 'c'];

for i = 1:length(N_vals)
    n = N_vals(i);
    x_nodes = linspace(-5, 5, n+1);
    y_nodes = f_runge(x_nodes);
    
    y_interp = zeros(size(x_plot1));
    for k = 1:length(x_plot1)
        sum_val = 0;
        for j = 1:(n+1)
            L_j = 1;
            for m_idx = 1:(n+1)
                if m_idx ~= j
                    L_j = L_j * (x_plot1(k) - x_nodes(m_idx)) / (x_nodes(j) - x_nodes(m_idx));
                end
            end
            sum_val = sum_val + y_nodes(j) * L_j;
        end
        y_interp(k) = sum_val;
    end
    plot(x_plot1, y_interp, colors(i), 'LineWidth', 1.2);
end

grid on;
title('Runge Phenomenon Demonstration: f(x) = 1/(1+x^2)');
legend('True Function', 'n=2', 'n=4', 'n=6', 'n=8', 'n=10', 'Location', 'north');
ylim([-0.5, 1.5]);

X = 0:10;
Y = [0, 0.79, 1.53, 2.19, 2.71, 3.03, 3.27, 2.89, 3.06, 3.19, 3.29];
M = [0.8, 1.05, 1.56, 0.72, 0.53, 0.27, -0.68, -0.2, 0.13, 0.15, 0.2];

x_plot2 = linspace(0, 10, 1000);
y_hermite = zeros(size(x_plot2));

for k = 1:length(x_plot2)
    xp = x_plot2(k);
    if xp == X(end)
        y_hermite(k) = Y(end);
        continue;
    end
    idx = find(X <= xp, 1, 'last');
    if idx == length(X)
        idx = length(X) - 1;
    end
    
    xi = X(idx); xi1 = X(idx+1);
    yi = Y(idx); yi1 = Y(idx+1);
    mi = M(idx); mi1 = M(idx+1);
    hi = xi1 - xi;
    
    t1 = (xp - xi) / hi;
    t2 = (xp - xi1) / hi;
    
    h00 = (1 + 2*t1) * (t2)^2;
    h10 = (1 - 2*t2) * (t1)^2;
    h01 = xp - xi;
    h11 = xp - xi1;
    
    y_hermite(k) = yi * h00 + yi1 * h10 + mi * h01 * (t2)^2 + mi1 * h11 * (t1)^2;
end

m0 = M(1);
mn = M(end);
y_spline = spline(X, [m0, Y, mn], x_plot2);

figure('Name', 'Hermite vs Spline', 'Position', [150, 150, 800, 500]);
plot(X, Y, 'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k');
hold on;
plot(x_plot2, y_hermite, 'b--', 'LineWidth', 1.8);
plot(x_plot2, y_spline, 'r-', 'LineWidth', 1.5);

grid on;
title('Comparison: Piecewise Cubic Hermite vs Cubic Spline (Clamped)');
legend('Given Data Points', 'Cubic Hermite Interpolation', 'Cubic Spline (Clamped Boundary)', 'Location', 'best');