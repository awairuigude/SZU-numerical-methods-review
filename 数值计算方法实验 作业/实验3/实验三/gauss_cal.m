function x = gauss_cal(A,b)
n = length(b);
B = [A b];

for k = 1:n-1
    [~,p] = max(abs(B(k:n,k)));
    p = p + k - 1;

    if p ~= k
        t = B(k,:);
        B(k,:) = B(p,:);
        B(p,:) = t;
    end

    for i = k+1:n
        m = B(i,k) / B(k,k);
        B(i,k:n+1) = B(i,k:n+1) - m * B(k,k:n+1);
    end
end

x = zeros(n,1);
x(n) = B(n,n+1) / B(n,n);

for i = n-1:-1:1
    s = B(i,i+1:n) * x(i+1:n);
    x(i) = (B(i,n+1) - s) / B(i,i);
end
end