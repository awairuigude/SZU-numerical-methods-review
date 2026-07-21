clc; clear;
% 习题四 1(1) 乘幂法迭代 3 次
A = [1 -1 0; -2 4 -2; 0 -1 1];
v = [1; 0; 0];

fprintf('=== 习题四 1(1) 乘幂法计算 ===\n');
for k = 1:3
    y = A * v;
    [~, idx] = max(abs(y));
    lambda = y(idx);
    v = y / lambda;
    
    fprintf('第 %d 次迭代:\n', k);
    fprintf('主特征值 mk = %.4f\n', lambda);
    fprintf('特征向量 vk = [%.4f, %.4f, %.4f]^T\n\n', v(1), v(2), v(3));
end