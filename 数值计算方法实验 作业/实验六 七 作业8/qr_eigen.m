function [D, k] = qr_eigen(A, ep, max_iter)
    n = size(A, 1);
    D = A;
    k = 0;
    
    while k < max_iter
        off_diag_A = D - diag(diag(D));
        if max(abs(off_diag_A(:))) < ep
            break;
        end
        
        [Q, R] = qr(D);
        D = R * Q;
        k = k + 1;
    end
    D = diag(diag(D)); 
end