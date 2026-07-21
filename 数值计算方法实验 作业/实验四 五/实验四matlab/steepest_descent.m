function [x, k, err_his] = steepest_descent(A, b, x0, ep, Nmax, x_exact)
x = x0; k = 0; err_his = [];
r = b - A * x; 

while norm(r, inf) > ep && k < Nmax
    k = k + 1;
    t = (r' * r) / (r' * A * r); 
    x = x + t * r;
    r = b - A * x; 
    err_his = [err_his, norm(x - x_exact, inf)];
end
end