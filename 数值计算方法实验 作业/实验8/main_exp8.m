clc; clear; close all;

x_base = 0:4;
x_plot1 = linspace(-0.5, 4.5, 200);
W = ones(5, length(x_plot1));
for i = 2:5
    W(i, :) = W(i-1, :) .* (x_plot1 - x_base(i-1));
end

figure('Name', 'Newton Basis Functions');
hold on;
colors = ['r', 'g', 'b', 'm', 'k'];
for i = 1:5
    plot(x_plot1, W(i,:), colors(i), 'LineWidth', 1.5);
end
grid on;
title('Basis Functions of 4th Degree Newton Interpolation');
legend('W_0(x)', 'W_1(x)', 'W_2(x)', 'W_3(x)', 'W_4(x)');

X = [20, 21, 22, 23, 24];
Y = [1.30103, 1.32222, 1.34242, 1.36173, 1.38021];
n = length(X);

D = zeros(n, n);
D(:, 1) = Y';
for j = 2:n
    for i = j:n
        D(i, j) = (D(i, j-1) - D(i-1, j-1)) / (X(i) - X(i-j+1));
    end
end

fprintf('0至4阶差商表矩阵 (下三角):\n');
disp(D);

x_val = 21.4;

X1 = X(1:4);
res1 = D(1,1);
term = 1;
for i = 2:4
    term = term * (x_val - X1(i-1));
    res1 = res1 + D(i,i) * term;
end

X2 = X(2:5);
res2 = D(2,1);
term = 1;
for i = 2:4
    term = term * (x_val - X2(i-1));
    res2 = res2 + D(i+1,i) * term;
end

fprintf('使用节点集 1 (20,21,22,23) 计算 N3(21.4) = %.5f\n', res1);
fprintf('使用节点集 2 (21,22,23,24) 计算 N3(21.4) = %.5f\n', res2);

x_plot2 = linspace(19, 25, 200);
y_plot2 = zeros(size(x_plot2));
for k = 1:length(x_plot2)
    val = D(1,1);
    t = 1;
    for i = 2:n
        t = t * (x_plot2(k) - X(i-1));
        val = val + D(i,i) * t;
    end
    y_plot2(k) = val;
end

figure('Name', 'Newton Interpolation Fit');
plot(x_plot2, y_plot2, 'b-', 'LineWidth', 1.5); hold on;
plot(X, Y, 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
grid on;
title('Data Points and N_4(x) Curve');
legend('N_4(x)', 'Given Data Points');