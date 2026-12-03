% ch5_sol_1.m. Lotka-Volterra Model.
% Parameters.
alpha=0.6;c=1.3;gamma=1;delta=3;
tspan=linspace(0,50,5000);
% Initial condition
Y0=[1;1];   
% Solve ODE system.
opts=odeset('RelTol',1e-10,'AbsTol',1e-12);
[t,Y]=ode45(@(t,Y) rhs(t,Y,alpha,c,gamma,delta),tspan,Y0,opts);
x=Y(:,1);y=Y(:,2);
% Time series.
figure
plot(t,x,'b','LineWidth',1.5)
hold on
plot(t,y,'r','LineWidth',1.5)
grid on
xlabel('Time')
ylabel('Population')
legend('Prey x','Predator y')
title('Lotka-Volterra Model')
set(gca,'FontSize', 14)
% Phase portrait.
figure
plot(x,y,'k','LineWidth',1.5)
grid on
xlabel('Prey x')
ylabel('Predator y')
title('Phase Portrait')
set(gca,'FontSize', 14)
function dY=rhs(~,Y,alpha,c,gamma,delta)
x=Y(1);
y=Y(2);
dx=x*(alpha-c*y);
dy=y*(gamma*x-delta);
dY=[dx;dy];
end