clc; clear;

A = [ 4 -2 -4;
     -2 17 10;
     -4 10  9];

b = [10;3;-7];

L = chol_cal(A);
y = forward_cal(L,b);
x = back_cal(L',y);

fprintf('第9题结果：\n');
fprintf('L = \n');
disp(L);
fprintf('x = \n');
disp(x);