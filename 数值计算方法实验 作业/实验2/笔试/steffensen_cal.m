function [res,k,his]=steffensen_cal(fai,x0,ep,max_num)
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
    x=x0;
    y=feval(fai,x0);
    z=feval(fai,y);

    x0=x0-(y-x0)^2/(z-2*y+x0);

    his=[his,x0];
    k=k+1;
end

res=x0;
if k==max_num
    warning('已达迭代上限')
end
end