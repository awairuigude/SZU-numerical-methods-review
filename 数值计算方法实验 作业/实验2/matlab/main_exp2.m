clc; clear; close all;

%% 原方程
f = @(x) x.^2 - 2*x - exp(x) + 2;
df = @(x) 2*x - 2 - exp(x);

%% 构造不动点迭代函数
% 由 x^2 - 2x - e^x + 2 = 0
% 可化为 e^x = x^2 - 2x + 2
% 即 x = ln(x^2 - 2x + 2)
fai = @(x) log(x.^2 - 2*x + 2);

%% 参数设置
ep = 1e-8;
x0 = 0.5;

%% 普通不动点迭代法
[res1,k1,his1] = precend_cal(fai,x0,ep);

%% Steffensen加速法
[res2,k2,his2] = steffensen_cal(fai,x0,ep);

%% Newton法
[res3,k3,his3] = newton_cal(f,df,x0,ep);

%% 简化Newton法
[res4,k4,his4] = newton_simple_cal(f,df,x0,ep);

%% Newton下山法
[res5,k5,his5] = newton_downhill_cal(f,df,x0,ep);

%% MATLAB自带函数
res6 = fzero(f,x0);

%% 输出结果
fprintf('普通不动点迭代法结果：x=%12.8f，迭代次数：%d\n',res1,k1);
fprintf('Steffensen加速法结果：x=%12.8f，迭代次数：%d\n',res2,k2);
fprintf('Newton法结果：x=%12.8f，迭代次数：%d\n',res3,k3);
fprintf('简化Newton法结果：x=%12.8f，迭代次数：%d\n',res4,k4);
fprintf('Newton下山法结果：x=%12.8f，迭代次数：%d\n',res5,k5);
fprintf('MATLAB自带函数结果：x=%12.8f\n',res6);

fprintf('\n带回原方程检验：\n');
fprintf('普通不动点迭代法：f(x)=%.8e\n', f(res1));
fprintf('Steffensen加速法：f(x)=%.8e\n', f(res2));
fprintf('Newton法：f(x)=%.8e\n', f(res3));
fprintf('简化Newton法：f(x)=%.8e\n', f(res4));
fprintf('Newton下山法：f(x)=%.8e\n', f(res5));
fprintf('MATLAB自带函数：f(x)=%.8e\n', f(res6));

%% 图像1：函数图像
x = linspace(-1,2,600);
y = f(x);

figure;
plot(x,y,'r','LineWidth',1.5);
hold on;
plot(res1,f(res1),'bo','MarkerSize',8);
plot(res2,f(res2),'k*','MarkerSize',8);
plot(res3,f(res3),'ms','MarkerSize',8);
plot(res4,f(res4),'gd','MarkerSize',8);
plot(res5,f(res5),'c^','MarkerSize',8);
plot(res6,f(res6),'rp','MarkerSize',8);
yline(0,'--b');
grid on;
xlabel('x');
ylabel('f(x)');
title('方程 f(x)=x^2-2x-e^x+2 的图像及根的位置');
legend('f(x)','普通不动点迭代法','Steffensen加速法','Newton法',...
       '简化Newton法','Newton下山法','fzero','y=0','Location','best');

%% 图像2：误差收敛曲线
err1 = abs(his1-res6);
err2 = abs(his2-res6);
err3 = abs(his3-res6);
err4 = abs(his4-res6);
err5 = abs(his5-res6);

figure;
semilogy(1:length(err1),err1,'bo-','LineWidth',1.2);
hold on;
semilogy(1:length(err2),err2,'r*-','LineWidth',1.2);
semilogy(1:length(err3),err3,'ks-','LineWidth',1.2);
semilogy(1:length(err4),err4,'md-','LineWidth',1.2);
semilogy(1:length(err5),err5,'g^-','LineWidth',1.2);
grid on;
xlabel('迭代次数');
ylabel('误差');
title('误差随迭代次数变化的收敛曲线');
legend('普通不动点迭代法','Steffensen加速法','Newton法',...
       '简化Newton法','Newton下山法','Location','best');

%% 图像3：迭代值变化曲线
figure;
plot(1:length(his1),his1,'bo-','LineWidth',1.2);
hold on;
plot(1:length(his2),his2,'r*-','LineWidth',1.2);
plot(1:length(his3),his3,'ks-','LineWidth',1.2);
plot(1:length(his4),his4,'md-','LineWidth',1.2);
plot(1:length(his5),his5,'g^-','LineWidth',1.2);
yline(res6,'--b');
grid on;
xlabel('迭代次数');
ylabel('x_k');
title('各方法迭代值变化曲线');
legend('普通不动点迭代法','Steffensen加速法','Newton法',...
       '简化Newton法','Newton下山法','fzero参考值','Location','best');