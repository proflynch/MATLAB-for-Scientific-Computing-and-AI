% ch7_sol_3.m.
% Process burst times
BT=[24 3 3];      % P1, P2, P3.
n=length(BT);
%% FCFS.
WT_fcfs=zeros(1,n);
for i=2:n
    WT_fcfs(i)=WT_fcfs(i-1)+BT(i-1);
end
TAT_fcfs=WT_fcfs+BT;
fprintf('FCFS Scheduling\n');
fprintf('Average Waiting Time = %.2f\n',mean(WT_fcfs));
fprintf('Average Turnaround Time = %.2f\n\n',mean(TAT_fcfs));

%% Round Robin.
quanta=[2 10 20];
for q=quanta
    remBT=BT;
    WT=zeros(1,n);
    t=0;

    while any(remBT>0)
        for i=1:n
            if remBT(i)>0
                if remBT(i)>q
                    t=t+q;
                    remBT(i)=remBT(i)-q;
                else
                    t=t+remBT(i);
                    WT(i)=t-BT(i);
                    remBT(i)=0;
                end
            end
        end
    end
    TAT=WT+BT;
    fprintf('Round Robin (q = %d)\n',q);
    fprintf('Average Waiting Time = %.2f\n',mean(WT));
    fprintf('Average Turnaround Time = %.2f\n\n',mean(TAT));
end