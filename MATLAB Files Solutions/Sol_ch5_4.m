% ch5_sol4.m.
% Parameters.
alpha=0.15;mu=6;tau=2.5;
% Equilibrium values.
YC=60;
KC=320;
% Delay.
lags=tau;
% Solution interval.
tspan=[0 500];
% Solve DDE.
sol=dde23(@(t,x,Z) ddefun(t,x,Z,alpha,mu,YC,KC), ...
    lags, ...
    @(t) history(t), ...
    tspan);
% Extract solution.
t=linspace(0,500,2000);
X=deval(sol,t);
y=X(1,:);
k=X(2,:);
% Time series.
figure
plot(t,y,'b','LineWidth',2)
hold on
plot(t,k,'r','LineWidth',2)
grid on
xlabel('Time')
ylabel('State')
legend('y(t)','k(t)')
title('Improved Kaldor DDE')
% Phase portrait
figure
plot(y,k,'k','LineWidth',2)
grid on
xlabel('y')
ylabel('k')
title('Phase Portrait')

function dxdt=ddefun(~,x,Z,alpha,mu,YC,KC)
Ytau=Z(1);      % delayed y
Y=x(1)-YC;
K=x(2)-KC;
dy=alpha*(mu*Y-(Y^3)/3-K);
dk=Ytau-YC;
dxdt=[dy;dk];
end
%--------------------------------------------------
function s=history(~)
s = [30;260];
end
