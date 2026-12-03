% Ch24_sol2.
% Generate Lorenz data.
sigma=10;rho=28;beta=8/3;
tspan=[0 50];X0=[1;1;1];
[t,X]=ode45(@(t,X) [
    sigma*(X(2)-X(1));
    rho*X(1)-X(2)-X(1)*X(3);
    X(1)*X(2)-beta*X(3)],...
    tspan,X0);
x=X(:,1);
% Normalise.
x=(x-mean(x))/std(x);
% Create delay coordinates.
p=10;   % Number of previous samples.
N=length(x)-p;
A=zeros(N,p);
b=zeros(N,1);
for k = 1:N
    A(k,:)=x(k:k+p-1)';
    b(k)=x(k+p);
end
% Training and testing.
ntrain=round(0.8*N);
Atrain=A(1:ntrain,:);
btrain=b(1:ntrain);
Atest=A(ntrain+1:end,:);
btest=b(ntrain+1:end);
% Linear predictor.
w=Atrain\btrain;
% Predictions.
ypred=Atest*w;
rmse=sqrt(mean((ypred-btest).^2));
fprintf('RMSE = %.4f\n',rmse)
% Plot.
figure
subplot(2,1,1)
plot(t,x,'b')
title('Lorenz Chaotic Time Series')
xlabel('Time')
ylabel('x(t)')
grid on
subplot(2,1,2)
plot(btest,'k','LineWidth',1.5)
hold on
plot(ypred,'r--','LineWidth',1.5)
legend('Actual','Predicted')
title(['Prediction (RMSE = ',num2str(rmse),')'])
xlabel('Sample')
ylabel('Normalised x(t)')
grid on
