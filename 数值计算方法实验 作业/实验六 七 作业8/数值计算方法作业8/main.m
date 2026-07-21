clc; clear;

fprintf('============= 习题五 第 8 题 =============\n');
fprintf('【计算与推导过程】\n');

fprintf('1. 确定误差公式：\n');
fprintf('   根据等距节点线性插值的截断误差公式：\n');
fprintf('   max|R1(x)| <= (M2 / 8) * h^2 <= 0.5 * 10^(-4)\n\n');

fprintf('2. 计算 M2 (二阶导数绝对值的最大值)：\n');
fprintf('   已知 f(x) = sin(x)，求导可得 f''(x) = -sin(x)\n');
fprintf('   在区间 [0, pi] 上，|-sin(x)| 的最大值为 1\n');
fprintf('   故 M2 = 1\n\n');

fprintf('3. 代入数据解不等式：\n');
fprintf('   (1 / 8) * h^2 <= 0.5 * 10^(-4)\n');
fprintf('   h^2 <= 8 * 0.5 * 10^(-4)\n');
fprintf('   h^2 <= 4 * 10^(-4)\n\n');

% 实际数值计算
M2 = 1;
max_error = 0.5 * 1e-4;
h_square = max_error * 8 / M2;
h_max = sqrt(h_square);

fprintf('4. 最终开方求解：\n');
fprintf('   h <= sqrt(%g)\n', h_square);
fprintf('   h <= %g\n\n', h_max);

fprintf('【结论】\n');
fprintf('该函数表的步长 h 应满足 h <= 0.02 才能满足截断误差要求。\n');
fprintf('==========================================\n');