clc; clear; close all;

% 1. 题目数据输入
A = [5 -1 -1 -1 -1;
    -1  5 -1 -1 -1;
    -1 -1  5 -1 -1;
    -1 -1 -1  5 -1;
    -1 -1 -1 -1  5];
b = [-1; 1; -2; 2; -3];

n = length(b);
x0 = zeros(n, 1);  
ep = 1e-5;         
Nmax = 500;        

% 2. 求解
x_exact = A \ b;
[x_jacobi, k_jacobi, err_jacobi] = jacobif1(A, b, x0, ep, Nmax, x_exact);
[x_gs, k_gs, err_gs] = gaussseidel3(A, b, x0, ep, Nmax, x_exact);
omega = 1.2;
[x_sor, k_sor, err_sor] = sor(A, b, omega, x0, ep, Nmax, x_exact);
[x_sd, k_sd, err_sd] = steepest_descent(A, b, x0, ep, Nmax, x_exact);

% 3. 打印结果
fprintf('精确解:\n'); disp(x_exact');
fprintf('Jacobi迭代 %d 次, 结果:\n', k_jacobi); disp(x_jacobi');
fprintf('Gauss-Seidel迭代 %d 次, 结果:\n', k_gs); disp(x_gs');
fprintf('SOR(w=%.1f)迭代 %d 次, 结果:\n', omega, k_sor); disp(x_sor');
fprintf('最速下降法迭代 %d 次, 结果:\n', k_sd); disp(x_sd');

% 4. 绘图
figure;
semilogy(err_jacobi, 'b-o', 'LineWidth', 1.2); hold on;
semilogy(err_gs, 'r-s', 'LineWidth', 1.2);
semilogy(err_sor, 'g-^', 'LineWidth', 1.2);
semilogy(err_sd, 'm-*', 'LineWidth', 1.2);
grid on;
xlabel('迭代次数'); ylabel('误差 (无穷范数)');
title('误差随迭代次数变化的收敛曲线');
legend('Jacobi', 'Gauss-Seidel', 'SOR', '最速下降法');