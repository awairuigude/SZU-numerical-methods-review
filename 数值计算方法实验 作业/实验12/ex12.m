% ===== 替换实验十二最后的绘图代码 =====
figure('Name', '最小二乘拟合与插值对比', 'Position', [150, 150, 800, 500]);
plot(x_plot, curve_ls, 'b-', 'LineWidth', 2); hold on;
plot(x_plot, curve_lag, 'r--', 'LineWidth', 1.5);
plot(x, y, 'ko', 'MarkerSize', 7, 'MarkerFaceColor', 'k');
plot(x_lag, y_lag, 'rs', 'MarkerSize', 9, 'LineWidth', 1.5);

grid on;
title('三次最小二乘拟合与三次 Lagrange 插值对比图');
xlabel('自变量 x'); 
ylabel('函数值 y');
legend('最小二乘拟合曲线 (三种方法完全重合)', ...
       'Lagrange 插值曲线 (选用4个节点)', ...
       '所有给定的离散数据点', ...
       '用于 Lagrange 插值的节点', ...
       'Location', 'northwest');

% 提示：如果你运行后发现中文字符变成了方块（乱码），
% 可以在最后加上下面这句强制指定中文字体的代码：
% set(gca, 'FontName', 'Microsoft YaHei', 'FontSize', 10);