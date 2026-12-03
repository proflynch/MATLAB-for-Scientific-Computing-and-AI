% Ch7_sol_1.m. Compare Quick Sort and MATLAB Sort.
n=10000;
A=rand(1,n);
% MATLAB sort.
tic
B1=sort(A);
t1=toc;
% Quick sort.
tic
B2=quicksort(A);
t2=toc;
fprintf('MATLAB sort: %f seconds\n', t1);
fprintf('Quick Sort : %f seconds\n', t2);

% Quick Sort function.
function S = quicksort(A)
if length(A) <= 1
    S = A;
    return
end
pivot=A(1);
left=A(A<pivot);
right=A(A>pivot);
S=[quicksort(left) pivot quicksort(right)];
end