%不动点迭代法
function [res,k,his]=precend_cal(fai,x0,ep,max_num)
if nargin<4
    max_num=500;
end
if nargin<3
    ep=1e-5;
end

x=x0;
x0=x+2*ep;
k=0;
his=[];

while abs(x-x0)>ep && k<max_num
    x0=x;
    x=feval(fai,x0);
    his=[his,x];
    k=k+1;
end

res=x;
if k==max_num
    warning('已达迭代上限')
end
end