clc;clear;
%% 二分法
f=@(x) x.^3-x.^2-1;
ep = 1e-5;
a=1;b=2;
[res1,k1,his1]=mid_cal(f,a,b,ep);

%% 不动点迭代法
fai=@(x) (x.^2+1).^(1/3);
x0=1.5;
[res2,k2,his2]=precend_cal(fai,x0,ep);

%% MATLAB自带函数
res3 = fzero(f,[1,2]);

%% 输出结果
fprintf('二分法结果：x=%8f，迭代次数：%d\n',res1,k1);
fprintf('不动点迭代结果：x=%8f，迭代次数：%d\n',res2,k2);
fprintf('MATLAB自带函数结果：x=%8f\n',res3);

fprintf('二分法带回检验：f(x)=%.8e\n', f(res1));
fprintf('不动点迭代法带回检验：f(x)=%.8e\n', f(res2));
fprintf('MATLAB自带函数带回检验：f(x)=%.8e\n', f(res3));

%% 图像1：函数图像
x=linspace(1,2,600);
y=f(x);
figure;
plot(x,y,'r','LineWidth',1.5);
hold on;
plot(res1,f(res1),'bo','MarkerSize',8);
plot(res2,f(res2),'k*','MarkerSize',8);
plot(res3,f(res3),'ms','MarkerSize',8);
yline(0,'--g');
grid on;
xlabel('x');
ylabel('f(x)');
title('方程 f(x)=x^3-x^2-1 的图像及根的位置');
legend('f(x)=x^3-x^2-1','二分法','不动点迭代法','fzero','y=0','Location','best');

%% 图像2：误差收敛曲线
err1 = abs(his1-res3);
err2 = abs(his2-res3);

figure;
semilogy(1:length(err1),err1,'bo-','LineWidth',1.2);
hold on;
semilogy(1:length(err2),err2,'r*-','LineWidth',1.2);
grid on;
xlabel('迭代次数');
ylabel('误差');
title('误差随迭代次数变化的收敛曲线');
legend('二分法','不动点迭代法','Location','best');