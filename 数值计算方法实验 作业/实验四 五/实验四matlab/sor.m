function [x, k, err_his] = sor(A, b, omega, x0, ep, Nmax, x_exact)
n = length(b); k = 0; err_his = [];
x = x0; x0_old = x + 2*ep;
L = tril(A, -1); U = triu(A, 1); x1 = zeros(n, 1);

while norm(x0_old - x, inf) > ep && k < Nmax
    k = k + 1; x0_old = x;
    for i = 1:n
        x1(i) = (b(i) - L(i, 1:i-1)*x(1:i-1, 1) - U(i, i+1:n)*x0_old(i+1:n, 1)) / A(i,i);
        x(i) = (1 - omega)*x0_old(i) + omega*x1(i);
    end
    err_his = [err_his, norm(x - x_exact, inf)];
end
end