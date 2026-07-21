clc; clear;

% 习题五 第 7 题：求二次 Hermite 插值多项式 (无需 Symbolic Toolbox)

% 设二次多项式为 P(x) = a*x^2 + b*x + c
% 其一阶导数为 P'(x) = 2*a*x + b

% 根据已知 f(x) = exp(x) 设定条件数值
f0 = exp(0);   % f(0) = 1
df0 = exp(0);  % f'(0) = 1
f1 = exp(1);   % f(1) = e

% 根据插值条件建立线性方程组 M * v = Y, 其中未知系数向量 v = [a; b; c]'
% 条件1: P(0) = 1  => 0*a + 0*b + 1*c = 1
% 条件2: P'(0) = 1 => 0*a + 1*b + 0*c = 1
% 条件3: P(1) = e  => 1*a + 1*b + 1*c = e

M = [0, 0, 1;   
     0, 1, 0;   
     1, 1, 1];  

Y = [f0; df0; f1];

% 利用 MATLAB 矩阵左除直接求解系数 [a; b; c]
v = M \ Y;
a = v(1);
b = v(2);
c = v(3);

% 打印最终结果
fprintf('=== 习题五 第 7 题 求解结果 ===\n');
fprintf('根据插值条件，解得方程组系数为:\n');
fprintf('a = %.4f  (精确值为 e - 2)\n', a);
fprintf('b = %.4f\n', b);
fprintf('c = %.4f\n\n', c);

fprintf('最终的二次多项式 P(x) 为:\n');
fprintf('P(x) = %.4f * x^2 + %.4f * x + %.4f\n', a, b, c);clc; clear;

% 习题五 第 7 题：求二次 Hermite 插值多项式 (无需 Symbolic Toolbox)

% 设二次多项式为 P(x) = a*x^2 + b*x + c
% 其一阶导数为 P'(x) = 2*a*x + b

% 根据已知 f(x) = exp(x) 设定条件数值
f0 = exp(0);   % f(0) = 1
df0 = exp(0);  % f'(0) = 1
f1 = exp(1);   % f(1) = e

% 根据插值条件建立线性方程组 M * v = Y, 其中未知系数向量 v = [a; b; c]'
% 条件1: P(0) = 1  => 0*a + 0*b + 1*c = 1
% 条件2: P'(0) = 1 => 0*a + 1*b + 0*c = 1
% 条件3: P(1) = e  => 1*a + 1*b + 1*c = e

M = [0, 0, 1;   
     0, 1, 0;   
     1, 1, 1];  

Y = [f0; df0; f1];

% 利用 MATLAB 矩阵左除直接求解系数 [a; b; c]
v = M \ Y;
a = v(1);
b = v(2);
c = v(3);

% 打印最终结果
fprintf('=== 习题五 第 7 题 求解结果 ===\n');
fprintf('根据插值条件，解得方程组系数为:\n');
fprintf('a = %.4f  (精确值为 e - 2)\n', a);
fprintf('b = %.4f\n', b);
fprintf('c = %.4f\n\n', c);

fprintf('最终的二次多项式 P(x) 为:\n');
fprintf('P(x) = %.4f * x^2 + %.4f * x + %.4f\n', a, b, c);