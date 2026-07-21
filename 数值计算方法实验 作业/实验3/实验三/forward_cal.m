function y = forward_cal(L,b)
n = length(b);
y = zeros(n,1);

for i = 1:n
    s = L(i,1:i-1) * y(1:i-1);
    y(i) = (b(i) - s) / L(i,i);
end
end