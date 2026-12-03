% Ch2_sol_4c.m.
figure;syms x y;
fimplicit(x^2-2*x*y-y^1-1,'r','LineWidth',2)
axis([-3 3 -4 3]);
xlabel('x'),ylabel('y');
title('Hyperbola');