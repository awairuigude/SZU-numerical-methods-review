clc; clear; close all;

tspan = [0, 100];
y0 = [1; 1; 1];
options = odeset('RelTol', 1e-6, 'AbsTol', 1e-6);

[~, y_lorenz] = ode45(@lorenz, tspan, y0, options);
[~, y_chen] = ode45(@chen, tspan, y0, options);
[~, y_lu] = ode45(@lu, tspan, y0, options);
[~, y_chua] = ode45(@chua, tspan, y0, options);

figure('Name', '典型混沌系统相空间可视化', 'Position', [100, 100, 900, 800]);

subplot(2,2,1);
plot3(y_lorenz(:,1), y_lorenz(:,2), y_lorenz(:,3), 'b', 'LineWidth', 0.5);
title('Lorenz System'); grid on; xlabel('x'); ylabel('y'); zlabel('z');

subplot(2,2,2);
plot3(y_chen(:,1), y_chen(:,2), y_chen(:,3), 'r', 'LineWidth', 0.5);
title('Chen System'); grid on; xlabel('x'); ylabel('y'); zlabel('z');

subplot(2,2,3);
plot3(y_lu(:,1), y_lu(:,2), y_lu(:,3), 'g', 'LineWidth', 0.5);
title('Lü System'); grid on; xlabel('x'); ylabel('y'); zlabel('z');

subplot(2,2,4);
plot3(y_chua(:,1), y_chua(:,2), y_chua(:,3), 'm', 'LineWidth', 0.5);
title('Chua Circuit'); grid on; xlabel('x'); ylabel('y'); zlabel('z');

function dy = lorenz(~, y)
    dy = [10*(y(2) - y(1));
          28*y(1) - y(1)*y(3) - y(2);
          y(1)*y(2) - (8/3)*y(3)];
end

function dy = chen(~, y)
    dy = [35*(y(2) - y(1));
          -7*y(1) - y(1)*y(3) + 28*y(2);
          y(1)*y(2) - 3*y(3)];
end

function dy = lu(~, y)
    dy = [36*(y(2) - y(1));
          -y(1)*y(3) + 20*y(2);
          y(1)*y(2) - 3*y(3)];
end

function dy = chua(~, y)
    fx = -(5/7)*y(1) - (3/14)*(abs(y(1) + 1) - abs(y(1) - 1));
    dy = [9*(-y(1) + y(2) - fx);
          y(1) - y(2) + y(3);
          -(100/7)*y(2)];
end