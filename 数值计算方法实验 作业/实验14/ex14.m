clc; clear;

f = @(x) cos(x);
a = 0; b = pi/2;
tol = 0.5e-6;
exact_val = 1.0;

n = 1;
h = (b - a) / n;
T_old = (h / 2) * (f(a) + f(b));
T_new = T_old;
iter_trap = 0;
while true
    iter_trap = iter_trap + 1;
    x_mid = a + h/2 : h : b;
    T_new = T_old / 2 + (h / 2) * sum(f(x_mid));
    if abs(T_new - T_old) < tol
        break;
    end
    T_old = T_new;
    h = h / 2;
end

simp_val = adaptive_simpson(f, a, b, tol);

R = zeros(10, 10);
h = b - a;
R(1,1) = (h / 2) * (f(a) + f(b));
iter_romberg = 1;
for k = 2:10
    iter_romberg = k;
    sum_f = 0;
    for i = 1:2^(k-2)
        sum_f = sum_f + f(a + (i - 0.5) * h);
    end
    R(k,1) = 0.5 * R(k-1,1) + (h/2) * sum_f;
    for j = 2:k
        R(k,j) = R(k,j-1) + (R(k,j-1) - R(k-1,j-1)) / (4^(j-1) - 1);
    end
    if abs(R(k,k) - R(k-1,k-1)) < tol
        romberg_val = R(k,k);
        break;
    end
    h = h / 2;
end

fprintf('积分目标: int(cos(x), 0, pi/2), 精度要求 < 0.5e-6\n');
fprintf('精确真值: %.8f\n\n', exact_val);
fprintf('1. 变步长梯形求积: \n计算结果: %.8f | 误差: %e | 迭代次数: %d\n\n', T_new, abs(exact_val - T_new), iter_trap);
fprintf('2. 自适应 Simpson 求积: \n计算结果: %.8f | 误差: %e\n\n', simp_val, abs(exact_val - simp_val));
fprintf('3. Romberg 求积: \n计算结果: %.8f | 误差: %e | 外推层数: %d\n', romberg_val, abs(exact_val - romberg_val), iter_romberg);

function I = adaptive_simpson(f, a, b, tol)
    c = (a + b) / 2;
    S = (b - a) / 6 * (f(a) + 4*f(c) + f(b));
    I = recursive_simpson(f, a, b, tol, S);
end

function I = recursive_simpson(f, a, b, tol, S)
    c = (a + b) / 2;
    d = (a + c) / 2;
    e = (c + b) / 2;
    S1 = (c - a) / 6 * (f(a) + 4*f(d) + f(c));
    S2 = (b - c) / 6 * (f(c) + 4*f(e) + f(b));
    if abs(S - (S1 + S2)) / 15 < tol || (b - a) < 1e-6
        I = S1 + S2 + (S - (S1 + S2)) / 15;
    else
        I = recursive_simpson(f, a, c, tol/2, S1) + recursive_simpson(f, c, b, tol/2, S2);
    end
end