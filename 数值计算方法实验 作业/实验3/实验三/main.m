clc; clear; close all;

A = [0.05  0    1    2   10;
     0    -2    3    0    2;
     1    -1   0.8   0    1;
     2     0   -1   12    3;
     0.7   2    0    0   -1];

b = [6;
    -1;
     5;
     0.5;
     2];

% 1. 列主元Gauss消去法
x1 = gauss_cal(A,b);

% 2. Doolittle分解法
[L1,U1] = doolittle_cal(A);
y1 = forward_cal(L1,b);
x2 = back_cal(U1,y1);

% 3. Crout分解法
[L2,U2] = crout_cal(A);
y2 = forward_cal(L2,b);
x3 = back_cal(U2,y2);

% 4. MATLAB自带结果
x4 = A\b;
x5 = inv(A)*b;

fprintf('列主元Gauss消去法结果：\n');
for i = 1:length(x1)
    fprintf('%.5g\n', x1(i));
end

fprintf('\nDoolittle分解结果：\n');
fprintf('L = \n');
for i = 1:size(L1,1)
    for j = 1:size(L1,2)
        fprintf('%.5g\t', L1(i,j));
    end
    fprintf('\n');
end

fprintf('U = \n');
for i = 1:size(U1,1)
    for j = 1:size(U1,2)
        fprintf('%.5g\t', U1(i,j));
    end
    fprintf('\n');
end

fprintf('x = \n');
for i = 1:length(x2)
    fprintf('%.5g\n', x2(i));
end

fprintf('\nCrout分解结果：\n');
fprintf('L = \n');
for i = 1:size(L2,1)
    for j = 1:size(L2,2)
        fprintf('%.5g\t', L2(i,j));
    end
    fprintf('\n');
end

fprintf('U = \n');
for i = 1:size(U2,1)
    for j = 1:size(U2,2)
        fprintf('%.5g\t', U2(i,j));
    end
    fprintf('\n');
end

fprintf('x = \n');
for i = 1:length(x3)
    fprintf('%.5g\n', x3(i));
end

fprintf('\nMATLAB反斜杠结果：\n');
for i = 1:length(x4)
    fprintf('%.5g\n', x4(i));
end

fprintf('\nMATLAB逆矩阵结果：\n');
for i = 1:length(x5)
    fprintf('%.5g\n', x5(i));
end

r1 = A*x1 - b;
r2 = A*x2 - b;
r3 = A*x3 - b;
r4 = A*x4 - b;

fprintf('\nGauss法残差：%.8e\n', norm(r1,inf));
fprintf('Doolittle法残差：%.8e\n', norm(r2,inf));
fprintf('Crout法残差：%.8e\n', norm(r3,inf));
fprintf('MATLAB A\\b残差：%.8e\n', norm(r4,inf));