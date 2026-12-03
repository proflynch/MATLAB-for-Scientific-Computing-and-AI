% Ch18_sol3.
% Delay (days).
tau=2;
% Solve DDE.
sol=dde23(@ddefun,tau,@history,[0 60]);
% Extract solution.
t=linspace(0,60,1000);
Y=deval(sol,t);
M=Y(1,:);   % Memory retention.
C=Y(2,:);   % Consolidation.
A=Y(3,:);   % Anxiety.
% Plot results.
figure
subplot(3,1,1)
plot(t,M,'b','LineWidth',2)
ylabel('M(t)')
title('Memory Retention DDE Model')
grid on
subplot(3,1,2)
plot(t,C,'r','LineWidth',2)
ylabel('C(t)')
grid on
subplot(3,1,3)
plot(t,A,'k','LineWidth',2)
xlabel('Time (days)')
ylabel('A(t)')
grid on
% DDE System.
function dydt=ddefun(t,y,Z)
tauM=Z(1);       % M(t-tau).
M=y(1);C=y(2);A=y(3);
% Example study input (weekly revision sessions).
L=15*exp(-((t-10)/2).^2) ...
    + 15*exp(-((t-25)/2).^2) ...
    + 15*exp(-((t-40)/2).^2);
dM=-0.25*M+0.4*C-0.05*A+L;
dC=0.15*tauM*(1-0.01*C)-0.02*C;
dA=-0.15*A+0.3*max(0,65-tauM);
dydt=[dM;dC;dA];
end
% History Function.
function s=history(~)
% Given M(t)=20 for -2<=t<=0.
M0=20;C0=10;A0=20;
s=[M0;C0;A0];
end
