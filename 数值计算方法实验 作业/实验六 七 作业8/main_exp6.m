clc; clear; close all;

n = 10;
A = diag(2 * ones(n, 1)) + diag(-1 * ones(n-1, 1), 1) + diag(-1 * ones(n-1, 1), -1);
ep = 1e-5;
Nmax = 2000;

[V_eig, D_eig] = eig(A);
[V_jacobi, D_jacobi, k_jacobi] = jacobi_eigen(A, ep, Nmax);
[D_qr, k_qr] = qr_eigen(A, ep, Nmax);

fprintf('=== 实验六：特征值计算 ===\n\n');
fprintf('MATLAB eig 结果特征值:\n'); disp(diag(D_eig)');
fprintf('Jacobi 法 (迭代 %d 次) 特征值:\n', k_jacobi); disp(diag(D_jacobi)');
fprintf('QR 算法 (迭代 %d 次) 特征值:\n', k_qr); disp(diag(D_qr)');

% 取第一个特征向量对比 (处理正负号差异)
v1_eig = V_eig(:, 1);
v1_jacobi = V_jacobi(:, 1);
if sign(v1_eig(1)) ~= sign(v1_jacobi(1)), v1_jacobi = -v1_jacobi; end
fprintf('\n特征向量对比 (第一个):\n');
fprintf('eig:    '); disp(v1_eig');
fprintf('Jacobi: '); disp(v1_jacobi');