function x = zhuigan_cal(a,b,c,d)
n = length(b);

c1 = zeros(n-1,1);
d1 = zeros(n,1);

c1(1) = c(1) / b(1);
d1(1) = d(1) / b(1);

for i = 2:n-1
    t = b(i) - a(i-1)*c1(i-1);
    c1(i) = c(i) / t;
    d1(i) = (d(i) - a(i-1)*d1(i-1)) / t;
end

d1(n) = (d(n) - a(n-1)*d1(n-1)) / (b(n) - a(n-1)*c1(n-1));

x = zeros(n,1);
x(n) = d1(n);

for i = n-1:-1:1
    x(i) = d1(i) - c1(i)*x(i+1);
end
end