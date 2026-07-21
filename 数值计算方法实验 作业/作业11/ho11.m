clc; clear;

fprintf('================= 习题九 第 4 题 =================\n');
fprintf('使用四阶 Runge-Kutta 法，h = 0.1，精确到 4 位小数\n');
f4 = @(x, y) x^2 - y^2;
h = 0.1;
x4 = -1:h:0;
N4 = length(x4);
y4 = zeros(1, N4);
y4(1) = 0; % 初值 y(-1) = 0

fprintf('   x \t\t y (RK4)\n');
fprintf('------------------------\n');
fprintf('%5.1f \t %8.4f\n', x4(1), y4(1));

for i = 1:N4-1
    K1 = f4(x4(i), y4(i));
    K2 = f4(x4(i) + h/2, y4(i) + (h/2)*K1);
    K3 = f4(x4(i) + h/2, y4(i) + (h/2)*K2);
    K4 = f4(x4(i) + h, y4(i) + h*K3);
    
    y4(i+1) = y4(i) + (h/6) * (K1 + 2*K2 + 2*K3 + K4);
    fprintf('%5.1f \t %8.4f\n', x4(i+1), y4(i+1));
end
fprintf('\n');


fprintf('================= 习题九 第 6 题 =================\n');
fprintf('使用 Euler 及预估-校正法，h = 0.1，精确到 5 位小数\n');
f6 = @(x, y) x + y;
exact_sol = @(x) exp(x) - x - 1; % 修正后的精确解
x6 = 0:h:1;
N6 = length(x6);

y_euler = zeros(1, N6);
y_pc = zeros(1, N6);
y_euler(1) = 0; % 初值 y(0) = 0
y_pc(1) = 0;

fprintf('   x \t  Euler法 \t 预估-校正法 \t  精确解 \t  Euler误差 \t 预估-校正误差\n');
fprintf('---------------------------------------------------------------------------------\n');
exact_val0 = exact_sol(x6(1));
fprintf('%5.1f \t %8.5f \t %8.5f \t %8.5f \t %8.5f \t %8.5f\n', ...
    x6(1), y_euler(1), y_pc(1), exact_val0, 0, 0);

for i = 1:N6-1
    % 1. Euler 方法
    y_euler(i+1) = y_euler(i) + h * f6(x6(i), y_euler(i));
    
    % 2. 预估-校正方法 (改进的 Euler)
    y_pred = y_pc(i) + h * f6(x6(i), y_pc(i)); % 预估
    y_pc(i+1) = y_pc(i) + (h/2) * (f6(x6(i), y_pc(i)) + f6(x6(i+1), y_pred)); % 校正
    
    % 精确解与误差计算
    exact_val = exact_sol(x6(i+1));
    err_euler = abs(exact_val - y_euler(i+1));
    err_pc = abs(exact_val - y_pc(i+1));
    
    fprintf('%5.1f \t %8.5f \t %8.5f \t %8.5f \t %8.5f \t %8.5f\n', ...
        x6(i+1), y_euler(i+1), y_pc(i+1), exact_val, err_euler, err_pc);
end