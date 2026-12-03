% ch2_sol_4e.m. Parametric curve.
t=linspace(-4,4,1000);
x=t.^2-3*t;
y=t.^3-9*t;
figure
plot(x,y,'b','LineWidth',2)
grid on
axis equal
xlabel('x')
ylabel('y')
title('x = t^2 - 3t,  y = t^3 - 9t')
% Export as EPS and 300 dpi.
print('-depsc2','-r300','Parametric_Curve.eps')