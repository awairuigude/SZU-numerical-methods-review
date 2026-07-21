function [res,k,his]=newton_simple_cal(f,df,x0,ep,max_num)
if nargin<5
    max_num=500;
end
if nargin<4
    ep=1e-5;
end

d0=feval(df,x0);   % 固定导数
x=x0;
x0=x+2*ep;
k=0;
his=[];

while abs(x-x0)>ep && k<max_num
    x0=x;
    x=x0-feval(f,x0)/d0;

    his=[his,x];
    k=k+1;
end

res=x;
if k==max_num
    warning('已达迭代上限')
end
end