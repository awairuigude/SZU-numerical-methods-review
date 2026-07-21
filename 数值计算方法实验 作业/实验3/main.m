clc; clear;

% 习题三 1(1) 顺序Gauss消去法
A1=[2 -1 3;4 2 5;1 2 0];
b1=[1;4;7];
[x1,k1]=Gauss_s1(A1,b1);

% 习题三 2 列主元Gauss消去法
A2=[3 -1 4;-1 2 -2;2 -3 -2];
b2=[7;-1;0];
[x2,k2]=Gauss_x2(A2,b2);

fprintf('===== 习题三1(1) 顺序Gauss消去法结果 =====\n');
fprintf('x1=%8f，x2=%8f，x3=%8f，消元步数：%d\n',x1(1),x1(2),x1(3),k1);
fprintf('\n===== 习题三2 列主元Gauss消去法结果 =====\n');
fprintf('x1=%8f，x2=%8f，x3=%8f，消元步数：%d\n',x2(1),x2(2),x2(3),k2);

% 顺序Gauss消去法函数
function [x,k]=Gauss_s1(A,b)
if nargin<3
    ep=1e-5;
end
n=length(b);
A=[A,b];
k=0;

for k_col=1:(n-1)
    A((k_col+1):n,(k_col+1):(n+1))=A((k_col+1):n,(k_col+1):(n+1))-A((k_col+1):n,k_col)/A(k_col,k_col)*A(k_col,(k_col+1):(n+1));
    A((k_col+1):n,k_col)=zeros(n-k_col,1);
    k=k+1;
end

x=zeros(n,1); 
x(n)=A(n,n+1)/A(n,n);
for k_row=n-1:-1:1
    x(k_row,:)=(A(k_row,n+1)-A(k_row,(k_row+1):n)*x((k_row+1):n))/A(k_row,k_row);
end
end

% 列主元Gauss消去法函数
function [x,k]=Gauss_x2(A,b)
if nargin<3
    ep=1e-5;
end
n=length(b);
A=[A,b];
k=0;

for k_col=1:(n-1)
    [~,p]=max(abs(A(k_col:n,k_col)));
    p=p+k_col-1;
    if p>k_col
        t=A(k_col,:);
        A(k_col,:)=A(p,:);
        A(p,:)=t;
    end
    
    A((k_col+1):n,(k_col+1):(n+1))=A((k_col+1):n,(k_col+1):(n+1))-A((k_col+1):n,k_col)/A(k_col,k_col)*A(k_col,(k_col+1):(n+1));
    A((k_col+1):n,k_col)=zeros(n-k_col,1);
    k=k+1;
end

x=zeros(n,1); 
x(n)=A(n,n+1)/A(n,n);
for k_row=n-1:-1:1
    x(k_row,:)=(A(k_row,n+1)-A(k_row,(k_row+1):n)*x((k_row+1):n))/A(k_row,k_row);
end
end