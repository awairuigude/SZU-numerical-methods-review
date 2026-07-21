function [lambda, v, k, lambda_his] = power_method(A, v0, ep, max_iter)
    % 规范化初始向量
    v = v0;
    [~, idx] = max(abs(v));
    if v(idx) == 0
        error('初始向量不能为零向量');
    end
    v = v / v(idx); 
    
    lambda_old = 0;
    lambda_his = [];
    
    for k = 1:max_iter
        % 1. 矩阵与向量相乘
        y = A * v;
        
        % 2. 提取绝对值最大的分量作为特征值近似值
        [~, idx] = max(abs(y));
        lambda = y(idx);
        lambda_his = [lambda_his, lambda];
        
        % 3. 规范化向量
        v = y / lambda;
        
        % 4. 误差判断
        if abs(lambda - lambda_old) < ep
            return;
        end
        lambda_old = lambda;
    end
    warning('已达到最大迭代次数，可能未完全收敛');
end