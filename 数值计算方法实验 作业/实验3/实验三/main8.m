clc; clear;

A = [5  7  9 10;
     6  8 10  9;
     7 10  8  7;
     5  7  6  5];

b = [1;1;1;1];

[L,U] = doolittle_cal(A);
y = forward_cal(L,b);
x = back_cal(U,y);

fprintf('第8题结果：\n');
fprintf('L = \n');
disp(L);
fprintf('U = \n');
disp(U);
fprintf('x = \n');
disp(x);