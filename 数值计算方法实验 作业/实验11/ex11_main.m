clc; clear; close all;

f = @(x) sin(x);
a = -pi/2;
b = pi/2;
x_plot = linspace(a, b, 500);
y_true = f(x_plot);

N_vals = [2, 4, 6, 8, 10];

figure('Name', 'Best Uniform Approximation', 'Position', [100, 100, 1200, 500]);

subplot(1, 2, 1);
plot(x_plot, y_true, 'k-', 'LineWidth', 2); hold on; grid on;
title('f(x) = sin(x) and Approximations L_n(x)');
xlabel('x'); ylabel('y');

subplot(1, 2, 2);
hold on; grid on;
title('Error Distribution: f(x) - L_n(x)');
xlabel('x'); ylabel('Error');

colors = ['r', 'g', 'b', 'm', 'c'];
legend_str1 = {'f(x)=sin(x)'};
legend_str2 = {};

fprintf('=== 最佳一致逼近多项式误差分析 ===\n');

for idx = 1:length(N_vals)
    n = N_vals(idx);
    
    k = 0:n;
    t_k = cos((2*k + 1)*pi / (2*n + 2));
    x_nodes = (b - a)/2 * t_k + (b + a)/2;
    y_nodes = f(x_nodes);
    
    y_interp = zeros(size(x_plot));
    for i = 1:length(x_plot)
        sum_val = 0;
        for j = 1:(n+1)
            L_j = 1;
            for m = 1:(n+1)
                if m ~= j
                    L_j = L_j * (x_plot(i) - x_nodes(m)) / (x_nodes(j) - x_nodes(m));
                end
            end
            sum_val = sum_val + y_nodes(j) * L_j;
        end
        y_interp(i) = sum_val;
    end
    
    error_vals = y_true - y_interp;
    
    subplot(1, 2, 1);
    plot(x_plot, y_interp, colors(idx), 'LineWidth', 1.2);
    legend_str1{end+1} = sprintf('n=%d', n);
    
    subplot(1, 2, 2);
    plot(x_plot, error_vals, colors(idx), 'LineWidth', 1.2);
    legend_str2{end+1} = sprintf('n=%d', n);
    
    fprintf('阶数 n = %2d, 最大绝对误差: %e\n', n, max(abs(error_vals)));
end

subplot(1, 2, 1); legend(legend_str1, 'Location', 'northwest');
subplot(1, 2, 2); legend(legend_str2, 'Location', 'best');