clc; clear; close all;

f = @(x) sin(x.^2);
a = 0;
b = 1;

exact_val = integral(f, a, b);

I_rect = (b - a) * f((a + b) / 2);
I_trap = (b - a) / 2 * (f(a) + f(b));
I_simp = (b - a) / 6 * (f(a) + 4*f((a + b) / 2) + f(b));

fprintf('================ 第一部分：基本机械求积 ================\n');
fprintf('精确基准值      : %.10f\n', exact_val);
fprintf('中点矩形积分值  : %.10f , 误差: %e\n', I_rect, abs(exact_val - I_rect));
fprintf('基本梯形积分值  : %.10f , 误差: %e\n', I_trap, abs(exact_val - I_trap));
fprintf('基本Simpson积分 : %.10f , 误差: %e\n\n', I_simp, abs(exact_val - I_simp));

n_array = [2, 4, 6, 8, 10];
num_n = length(n_array);

err_nc = zeros(num_n, 1);
err_ct = zeros(num_n, 1);
err_cs = zeros(num_n, 1);

fprintf('================ 第二部分：n等分求积与误差对比 ================\n');
fprintf('  n | Newton-Cotes误差 |  复合梯形误差  | 复合Simpson误差\n');
fprintf('-------------------------------------------------------------\n');

for idx = 1:num_n
    n = n_array(idx);
    h = (b - a) / n;
    x = linspace(a, b, n+1)';
    y = f(x);
    
    V = zeros(n+1, n+1);
    b_vec = zeros(n+1, 1);
    for i = 1:(n+1)
        V(i, :) = x.^(i-1)';
        b_vec(i) = (b^i - a^i) / i;
    end
    w = V \ b_vec;
    I_nc = w' * y;
    
    I_ct = (h / 2) * (y(1) + 2*sum(y(2:end-1)) + y(end));
    
    I_cs = (h / 3) * (y(1) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)) + y(end));
    
    err_nc(idx) = abs(exact_val - I_nc);
    err_ct(idx) = abs(exact_val - I_ct);
    err_cs(idx) = abs(exact_val - I_cs);
    
    fprintf('%3d |   %e   |  %e  |  %e\n', n, err_nc(idx), err_ct(idx), err_cs(idx));
end

figure('Name', '误差对比', 'Position', [200, 200, 700, 500]);
semilogy(n_array, err_nc, 'ro-', 'LineWidth', 2, 'MarkerSize', 8); hold on;
semilogy(n_array, err_ct, 'bs--', 'LineWidth', 2, 'MarkerSize', 8);
semilogy(n_array, err_cs, 'm^-', 'LineWidth', 2, 'MarkerSize', 8);
grid on;
title('三种求积公式截断误差随 n 变化对比图');
xlabel('等分数 n');
ylabel('绝对误差 (对数坐标)');
legend('Newton-Cotes 误差', '复合梯形 误差', '复合 Simpson 误差', 'Location', 'best');