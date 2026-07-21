clc; clear;
ep = 1e-4;
x0 = 1.5;

fai1 = @(x) 1 + 1./(x.^2);
fai2 = @(x) (1 + x.^2).^(1/3);
fai3 = @(x) sqrt(1./(x - 1));

[res1,k1,his1] = precend_cal(fai1,x0,ep,100);
[res2,k2,his2] = precend_cal(fai2,x0,ep,100);
[res3,k3,his3] = precend_cal(fai3,x0,ep,20);

fprintf('迭代公式1结果：x=%8f，迭代次数：%d\n',res1,k1);
fprintf('迭代公式2结果：x=%8f，迭代次数：%d\n',res2,k2);
fprintf('迭代公式3结果：x=%8f，迭代次数：%d\n',res3,k3);