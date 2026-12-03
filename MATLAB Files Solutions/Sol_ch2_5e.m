% Ch2_sol_5e.m.
n=1;      % Also for n=3.
m=100;    % Also for m=200.
fprintf(' a    b    c\n');
fprintf('--------------\n');
for a=1:m
    for b=1:m
        c=b+n;
        if a^2+b^2==c^2
            fprintf('%3d %4d %4d\n',a,b,c);
        end
    end
end