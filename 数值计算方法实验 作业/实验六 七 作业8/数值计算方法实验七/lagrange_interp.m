function y_eval = lagrange_interp(x_nodes, y_nodes, x_eval)
    n = length(x_nodes);
    m = length(x_eval);
    y_eval = zeros(1, m);
    
    for k = 1:m
        sum_val = 0;
        for i = 1:n
            L_i = 1;
            for j = 1:n
                if i ~= j
                    L_i = L_i * (x_eval(k) - x_nodes(j)) / (x_nodes(i) - x_nodes(j));
                end
            end
            sum_val = sum_val + y_nodes(i) * L_i;
        end
        y_eval(k) = sum_val;
    end
end