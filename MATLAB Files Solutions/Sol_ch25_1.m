% Ch25_sol1.
% Input matrix. Sorry, there are misprints in the book.
% See column 8 in M.
M = [ ...
    0   0   0   0   0   0   0   0   0;
    0   0   0.9 0.8 0.8 0.9 0.3 0.1 0;
    0   0.2 0.6 0.1 0   0   0.1 0.2  0;
    0   0.3 0.4 0   0   0   0   0   0;
    0   0   0   0.3 0.5 0.6 0.2 0 0;
    0   0   0   0   0   0.1 0.5 0   0;
    0   0   0   0   0   0.2 0.7 0.4 0;
    0   0   0.1 0.6 0.3 0.4 0.3 0   0;
    0   0   0   0   0   0   0   0   0];
% Filter.
F=[ ...
   0 -1  2 -1  0;
   0 -1  2 -1  0;
   0 -1  2 -1  0;
   0 -1  2 -1  0;
   0 -1  2 -1  0];
% Manual convolution.
[m,n]=size(M);
[p,q]=size(F);
C=zeros(m-p+1,n-q+1);
for i=1:m-p+1
    for j=1:n-q+1
        block=M(i:i+p-1,j:j+q-1);
        C(i,j)=sum(sum(block .* F));
    end
end
disp('Convolution Output')
disp(C)
% ReLU.
R=max(C,0);
disp('ReLU Output')
disp(R)
% 3x3 max pooling with stride 1.
[m,n]=size(R);
P=zeros(m-2,n-2);
for i=1:m-2
    for j=1:n-2
        block=R(i:i+2,j:j+2);
        P(i,j)=max(block(:));
    end
end
disp('Max Pool Output')
disp(P)
% Flatten row-wise.
flat=reshape(P.',[],1);
disp('Flattened Vector')
disp(flat)