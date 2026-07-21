function [x, k, err_his] = jacobif1(A, b, x0, ep, Nmax, x_exact)
n = length(A); k = 0; err_his = [];
x = x0; x0_old = x + 2*ep; y = zeros(n,1);

while norm(x0_old - x, inf) > ep && k < Nmax
    k = k + 1; x0_old = x;
    for i = 1:n
        y(i) = b(i);
        for j = 1:n
            if j ~= i
                y(i) = y(i) - A(i,j) * x0_old(j);
            end
        end
        y(i) = y(i) / A(i,i);
    end
    x = y;
    err_his = [err_his, norm(x - x_exact, inf)]; 
end
end