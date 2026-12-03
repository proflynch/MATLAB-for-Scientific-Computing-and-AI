% ch2_sol_4d.m.
% Define x and y ranges.
[x,y]=meshgrid(linspace(-3,3,200),linspace(-1,1,200));
% Define z.
z=4*x.^2.*exp(y)-2*x.^4-exp(4*y);
figure
surf(x,y,z)
shading interp
colormap turbo
colorbar
mesh(x,y,z)
xlabel('x')
ylabel('y')
zlabel('z')
title('z = 4x^2e^y - 2x^4 - e^{4y}')
view(45,30)
set(gca,'FontSize',15);
grid on
