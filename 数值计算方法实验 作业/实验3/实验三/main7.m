clc; clear;

A = [1 0  2 0;
     0 1  1 1;
     2 0 -1 1;
     0 0  1 1];

[L,U] = doolittle_cal(A);

fprintf('第7题结果：\n');
fprintf('L = \n');
disp(L);
fprintf('U = \n');
disp(U);