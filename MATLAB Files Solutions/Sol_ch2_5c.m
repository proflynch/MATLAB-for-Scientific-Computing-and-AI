% Ch2_sol_5c.m. Logistic map: mu = 4.
mu=4;N=100;
x=zeros(1,N+1);
% Initial condition.
x(1)=0.2; % Set x(1)=0.2001, also.
% Iterate.
for n=1:N
    x(n+1)=mu*x(n)*(1-x(n));
end
% Plot iterations. You can also list.
figure
stem(0:N,x,'filled')
xlabel('Iteration n')
ylabel('x_n')
title('Logistic Map (\mu = 4)')
set(gca,'FontSize',15)
grid on