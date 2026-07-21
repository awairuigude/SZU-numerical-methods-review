function [V, D, k] = jacobi_eigen(A, ep, max_iter)
    n = size(A, 1);
    V = eye(n); 
    D = A;
    k = 0;
    
    while k < max_iter
        max_val = 0; p = 1; q = 2;
        for i = 1:n-1
            for j = i+1:n
                if abs(D(i,j)) > max_val
                    max_val = abs(D(i,j));
                    p = i; q = j;
                end
            end
        end
        
        if max_val < ep, break; end
        
        if D(p,p) == D(q,q)
            theta = pi / 4;
        else
            theta = 0.5 * atan(2 * D(p,q) / (D(p,p) - D(q,q)));
        end
        
        c = cos(theta); s = sin(theta);
        P = eye(n);
        P(p,p) = c; P(q,q) = c;
        P(p,q) = -s; P(q,p) = s;
        
        D = P' * D * P;
        V = V * P; 
        k = k + 1;
    end
    D = diag(diag(D)); 
end