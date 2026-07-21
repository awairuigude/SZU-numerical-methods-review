clc; clear;

fprintf('============= 习题四 第 3 题 =============\n');
A3 = [2, -1, -1; -1, 2, -1; -1, -1, 2];
ep = 1e-6;
max_iter = 100;
k = 0;
V = eye(3);
D = A3;

while k < max_iter
    off_diag = D - diag(diag(D));
    [max_val, idx] = max(abs(off_diag(:)));
    if max_val < ep
        break;
    end
    [p, q] = ind2sub(size(D), idx);
    if p > q, temp = p; p = q; q = temp; end
    
    if D(p,p) == D(q,q)
        theta = pi/4;
    else
        theta = 0.5 * atan(2 * D(p,q) / (D(p,p) - D(q,q)));
    end
    
    c = cos(theta); s = sin(theta);
    P = eye(3);
    P(p,p) = c; P(q,q) = c;
    P(p,q) = -s; P(q,p) = s;
    
    D = P' * D * P;
    V = V * P;
    k = k + 1;
end

D(abs(D) < 1e-10) = 0;
fprintf('用 Givens 变换化为对角阵后的 D = \n');
disp(D);
fprintf('提取出矩阵 A 的全部特征值为: %.4f, %.4f, %.4f\n\n', diag(D));


fprintf('============= 习题四 第 9 题 =============\n');
A9 = [1, 3, 4; 3, 1, 2; 4, 2, 1];

x = A9(2:3, 1);
e1 = [1; 0];
alpha = -sign(x(1)) * norm(x); 
u = x - alpha * e1;
v = u / norm(u);

H_sub = eye(2) - 2 * (v * v');
H = eye(3);
H(2:3, 2:3) = H_sub;
A_tri = H * A9 * H;

A_tri(abs(A_tri) < 1e-10) = 0;
H(abs(H) < 1e-10) = 0;

fprintf('构造的初等反射矩阵 H = \n');
disp(H);
fprintf('正交相似约化后的对称三对角矩阵 = \n');
disp(A_tri);