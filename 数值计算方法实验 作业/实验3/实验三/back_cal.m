function x = back_cal(U,y)
n = length(y);
x = zeros(n,1);

for i = n:-1:1
    s = U(i,i+1:n) * x(i+1:n);
    x(i) = (y(i) - s) / U(i,i);
end
end