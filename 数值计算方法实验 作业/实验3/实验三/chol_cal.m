function L = chol_cal(A)
n = size(A,1);
L = zeros(n);

for i = 1:n
    for j = 1:i
        if i == j
            s = 0;
            for k = 1:j-1
                s = s + L(j,k)^2;
            end
            L(j,j) = sqrt(A(j,j) - s);
        else
            s = 0;
            for k = 1:j-1
                s = s + L(i,k)*L(j,k);
            end
            L(i,j) = (A(i,j) - s) / L(j,j);
        end
    end
end
end