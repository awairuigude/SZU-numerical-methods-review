clc; clear;
% 习题三 11(3)：用收敛的 Gauss-Seidel 法求解
A = [2 1 1; 1 1 1; 1 1 2];
b = [0; 3; 1];
x = [0; 0; 0];
ep = 0.0005;

D = diag(diag(A)); L = -tril(A, -1); U = -triu(A, 1);
B = (D - L) \ U; 
f = (D - L) \ b;
k = 0; 
x_old = x + 2*ep;

while norm(x - x_old, inf) > ep && k < 1000
    x_old = x; 
    x = B * x_old + f; 
    k = k + 1;
end

fprintf('=== 习题三 11(3) 求解结果 ===\n');
fprintf('迭代次数 k = %d\n', k);
fprintf('解向量 x = [%.5f; %.5f; %.5f]\n', x(1), x(2), x(3));