function [x, k, err_his] = gaussseidel3(A, b, x0, ep, Nmax, x_exact)
k = 0; err_his = [];
x = x0; x0_old = x + 2*ep;
A1 = tril(A); iA1 = inv(A1);

while norm(x0_old - x, inf) > ep && k < Nmax
    k = k + 1; x0_old = x;
    x = -iA1 * (A - A1) * x0_old + iA1 * b;
    err_his = [err_his, norm(x - x_exact, inf)];
end
end