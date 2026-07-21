function [res,k,his]=newton_downhill_cal(f,df,x0,ep,max_num)
if nargin<5
    max_num=500;
end
if nargin<4
    ep=1e-5;
end

x=x0;
x0=x+2*ep;
k=0;
his=[];

while abs(x-x0)>ep && k<max_num
    x0=x;
    fx=feval(f,x0);
    dfx=feval(df,x0);

    x_new=x0-fx/dfx;    % 先做一次普通Newton
    lambda=1;

    % 若函数值没有下降，则逐步缩小步长
    while abs(feval(f,x_new)) > abs(fx)
        lambda=lambda/2;
        x_new=x0-lambda*fx/dfx;
        if lambda<1e-6
            break;
        end
    end

    x=x_new;
    his=[his,x];
    k=k+1;
end

res=x;
if k==max_num
    warning('已达迭代上限')
end
end