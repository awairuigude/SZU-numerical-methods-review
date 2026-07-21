%二分法
function [res,k,his]=mid_cal(f,a,b,ep)
if nargin<4
    ep=1e-5;
end
fa=feval(f,a);
fb=feval(f,b);
his=[];

if fa==0
    res=a;
    k=0;
    his=a;
    return;
end
if fb==0
    res=b;
    k=0;
    his=b;
    return;
end
if fa*fb>0
    res=NaN;
    k=-1;
    return;
end

k=0;
while(abs(a-b)/2>ep)
    x=(a+b)/2;
    his=[his,x];
    fx=feval(f,x);
    if fx==0
        res=x;
        return;
    end
    if fx*fa<0
        b=x;
    else
        a=x;
        fa=fx;
    end
    k=k+1;
end
res=(a+b)/2;
his=[his,res];