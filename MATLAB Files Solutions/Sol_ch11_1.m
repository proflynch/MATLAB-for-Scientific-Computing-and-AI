% Ch11 Sol 1.
% Parameters.
E=5;k1=0.02;k2=0.005;Cd=38000;alpha=5.35;
lambda=1.2;tau=10;Ca0=600;
tspan=[0 500];
% Initial conditions [Ca, Co, T].
y0=[600 1000 0];
% Solve ODE system.
[t,y]=ode45(@(t,y) [E-k1*(y(1)-y(2));
    k1*(y(1)-y(2))-k2*(y(2)-Cd);
    (alpha*log(y(1)/Ca0)-lambda*y(3))/tau
    ],tspan,y0);
% Extract variables.
Ca=y(:,1);Co=y(:,2);T=y(:,3);
% Plot solutions.
figure
subplot(3,1,1)
plot(t,Ca,'b','LineWidth',2)
ylabel('C_a')
title('Atmospheric and Ocean Carbon Model')
grid on
subplot(3,1,2)
plot(t,Co,'r','LineWidth',2)
ylabel('C_o')
grid on
subplot(3,1,3)
plot(t,T,'k','LineWidth',2)
xlabel('Time (years)')
ylabel('T')
grid on
% Approximate equilibrium values.
fprintf('Final atmospheric carbon Ca = %.2f\n',Ca(end))
fprintf('Final ocean carbon Co = %.2f\n',Co(end))
fprintf('Final temperature T = %.2f\n',T(end))