clc; clear; close all;

% 1. 题目数据输入
A = [0 1 2 3;
     2 3 0 1;
     3 0 1 2;
     1 2 3 0];
 
ep = 1e-5;         
Nmax = 500;        

% 设置三种不同的初始向量
v0_1 = [1; 0; 0; 0];
v0_2 = [1; -1; 1; -1];
v0_3 = [1; 2; 3; 4];

% 2. MATLAB 自带函数计算精确主特征值 (用于验证)
[V_exact, D_exact] = eig(A);
eigenvalues = diag(D_exact);
[max_eig_val, max_idx] = max(abs(eigenvalues));
lambda_exact = eigenvalues(max_idx);
v_exact = V_exact(:, max_idx);
v_exact = v_exact / max(abs(v_exact)); % 规范化

% 3. 调用幂法函数
[lambda1, v1, k1, his1] = power_method(A, v0_1, ep, Nmax);
[lambda2, v2, k2, his2] = power_method(A, v0_2, ep, Nmax);
[lambda3, v3, k3, his3] = power_method(A, v0_3, ep, Nmax);

% 4. 打印结果
fprintf('=== 实验五：幂法计算主特征值 ===\n\n');
fprintf('MATLAB 自带函数精确主特征值: %f\n\n', lambda_exact);

fprintf('【初始向量 1】 v0 = [1; 0; 0; 0]\n');
fprintf('迭代次数: %d\n', k1);
fprintf('主特征值近似值: %.6f\n', lambda1);
fprintf('主特征向量:\n'); disp(v1');

fprintf('【初始向量 2】 v0 = [1; -1; 1; -1]\n');
fprintf('迭代次数: %d\n', k2);
fprintf('主特征值近似值: %.6f\n', lambda2);
fprintf('主特征向量:\n'); disp(v2');

fprintf('【初始向量 3】 v0 = [1; 2; 3; 4]\n');
fprintf('迭代次数: %d\n', k3);
fprintf('主特征值近似值: %.6f\n', lambda3);
fprintf('主特征向量:\n'); disp(v3');

% 5. 绘制迭代过程可视化曲线
figure('Name', '幂法计算主特征值迭代过程可视化', 'Color', 'w');
plot(1:k1, his1, 'b-o', 'LineWidth', 1.5, 'MarkerSize', 5); hold on;
plot(1:k2, his2, 'r-s', 'LineWidth', 1.5, 'MarkerSize', 5);
plot(1:k3, his3, 'g-^', 'LineWidth', 1.5, 'MarkerSize', 5);
yline(lambda_exact, 'k--', 'LineWidth', 1.5); % 画出真实值参考线

grid on;
xlabel('迭代次数 k');
ylabel('主特征值近似值 m_k');
title('不同初始向量下幂法主特征值的收敛过程');
legend('v_0 = [1,0,0,0]^T', 'v_0 = [1,-1,1,-1]^T', 'v_0 = [1,2,3,4]^T', '理论精确值 \lambda = 6', 'Location', 'best');