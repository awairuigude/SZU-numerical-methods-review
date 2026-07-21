clc; clear;

fprintf('============= 习题七 第 1(1) 题 =============\n');
f1 = @(x) x ./ (4 + x.^2);
a1 = 0; b1 = 1; n1 = 8;
h1 = (b1 - a1) / n1;
x1 = a1:h1:b1;
y1 = f1(x1);
% 复合梯形公式
T8_1 = (h1/2) * (y1(1) + 2*sum(y1(2:end-1)) + y1(end));
% 复合 Simpson 公式
S8_1 = (h1/3) * (y1(1) + 4*sum(y1(2:2:end-1)) + 2*sum(y1(3:2:end-2)) + y1(end));
fprintf('被积函数: x/(4+x^2), 区间 [0,1], n=8\n');
fprintf('复合梯形公式计算结果 T8 = %.6f\n', T8_1);
fprintf('复合 Simpson 公式计算结果 S8 = %.6f\n\n', S8_1);

fprintf('============= 习题七 第 2(1) 题 =============\n');
f2 = @(x) 1 ./ (1 + x.^3);
a2 = 0; b2 = 1; n2 = 8;
h2 = (b2 - a2) / n2;
x2 = a2:h2:b2;
y2 = f2(x2);
% 复合梯形公式
T8_2 = (h2/2) * (y2(1) + 2*sum(y2(2:end-1)) + y2(end));
% 复合 Simpson 公式
S8_2 = (h2/3) * (y2(1) + 4*sum(y2(2:2:end-1)) + 2*sum(y2(3:2:end-2)) + y2(end));
fprintf('被积函数: 1/(1+x^3), 区间 [0,1], n=8\n');
fprintf('复合梯形公式计算结果 T8 = %.6f\n', T8_2);
fprintf('复合 Simpson 公式计算结果 S8 = %.6f\n\n', S8_2);

fprintf('============= 习题七 第 4(2) 题 =============\n');
f4 = @(x) x .* sin(x);
a4 = 0; b4 = 2*pi;
tol = 1e-3; % 误差不超过 10 的 -3 次方
R = zeros(10, 10);
R(1,1) = (b4 - a4) / 2 * (f4(a4) + f4(b4));
fprintf('Romberg 迭代计算中 (目标误差 < 1e-3)...\n');
for k = 2:10
    h = (b4 - a4) / (2^(k-2));
    sum_f = 0;
    for i = 1:2^(k-2)
        sum_f = sum_f + f4(a4 + (i - 0.5) * h);
    end
    R(k,1) = 0.5 * R(k-1,1) + (h/2) * sum_f;
    for j = 2:k
        R(k,j) = R(k,j-1) + (R(k,j-1) - R(k-1,j-1)) / (4^(j-1) - 1);
    end
    % 检查误差
    if abs(R(k,k) - R(k-1,k-1)) < tol
        fprintf('迭代在 k=%d 层达到精度要求！\n', k);
        final_val = R(k,k);
        break;
    end
end
fprintf('Romberg 方法最终求得积分值: %.6f\n\n', final_val);

fprintf('============= 习题七 第 12 题 =============\n');
% 换元后的函数 g(t)
g = @(t) 0.5 * sqrt(t + 2);
% Gauss 节点
t1 = -1/sqrt(3);
t2 = 1/sqrt(3);
% Gauss 公式计算
I_gauss = g(t1) + g(t2);
fprintf('经两点 Gauss 公式计算得:\n');
fprintf('I ≈ g(-1/sqrt(3)) + g(1/sqrt(3))\n');
fprintf('  = %.6f + %.6f\n', g(t1), g(t2));
fprintf('  = %.6f\n', I_gauss);