clc; clear; close all;

N = 10;
x_sub = linspace(-1, 1, 400);
x_lag = linspace(0, 10, 400);
x_her = linspace(-4, 4, 400);

figure('Name', 'Orthogonal Polynomials Visualization', 'Position', [100, 100, 1500, 900]);

subplot(2, 3, 1); hold on; grid on;
P = zeros(N+1, length(x_sub));
P(1, :) = 1; P(2, :) = x_sub;
plot(x_sub, P(1, :)); plot(x_sub, P(2, :));
for n = 1:N-1
    P(n+2, :) = ((2*n+1).*x_sub.*P(n+1, :) - n.*P(n, :)) / (n+1);
    plot(x_sub, P(n+2, :));
end
title('Legendre Polynomials'); xlim([-1 1]); ylim([-1.2 1.2]);

subplot(2, 3, 2); hold on; grid on;
T = zeros(N+1, length(x_sub));
T(1, :) = 1; T(2, :) = x_sub;
plot(x_sub, T(1, :)); plot(x_sub, T(2, :));
for n = 1:N-1
    T(n+2, :) = 2.*x_sub.*T(n+1, :) - T(n, :);
    plot(x_sub, T(n+2, :));
end
title('Chebyshev Polynomials (1st Kind)'); xlim([-1 1]); ylim([-1.2 1.2]);

subplot(2, 3, 3); hold on; grid on;
U = zeros(N+1, length(x_sub));
U(1, :) = 1; U(2, :) = 2.*x_sub;
plot(x_sub, U(1, :)); plot(x_sub, U(2, :));
for n = 1:N-1
    U(n+2, :) = 2.*x_sub.*U(n+1, :) - U(n, :);
    plot(x_sub, U(n+2, :));
end
title('Chebyshev Polynomials (2nd Kind)'); xlim([-1 1]); ylim([-6 6]);

subplot(2, 3, 4); hold on; grid on;
L = zeros(N+1, length(x_lag));
L(1, :) = 1; L(2, :) = 1 - x_lag;
plot(x_lag, L(1, :)); plot(x_lag, L(2, :));
for n = 1:N-1
    L(n+2, :) = ((2*n+1-x_lag).*L(n+1, :) - n.*L(n, :)) / (n+1);
    plot(x_lag, L(n+2, :));
end
title('Laguerre Polynomials'); xlim([0 10]); ylim([-5 5]);

subplot(2, 3, 5); hold on; grid on;
H = zeros(N+1, length(x_her));
H(1, :) = 1; H(2, :) = 2.*x_her;
plot(x_her, H(1, :)); plot(x_her, H(2, :));
for n = 1:N-1
    H(n+2, :) = 2.*x_her.*H(n+1, :) - 2*n.*H(n, :);
    plot(x_her, H(n+2, :));
end
title('Hermite Polynomials'); xlim([-4 4]); ylim([-1500 1500]);