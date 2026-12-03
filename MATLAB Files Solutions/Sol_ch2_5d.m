% Ch2_sol_5d.m. GCD.
a=12348;
b=14238;
while b ~=0
    r=mod(a,b);
    a=b;
    b=r;
end
fprintf('Greatest common divisor=%d\n',a);