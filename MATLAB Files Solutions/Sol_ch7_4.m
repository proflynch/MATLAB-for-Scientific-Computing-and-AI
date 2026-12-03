% ch7_sol_4.m.
% Conway's Game of Life with Pattern Detection.
N=100;
grid=rand(N)>0.9;
figure
totalTime=25;
steps=200;
pauseTime=totalTime/steps;

for step=1:steps
    % Pattern detection.
    % Still Lifes.
    blockCount=0;
    for i=1:N-1
        for j=1:N-1
            if isequal(grid(i:i+1,j:j+1),ones(2))
                blockCount=blockCount+1;
            end
        end
    end

    % Oscillators.
    blinkerCount=0;
    % Horizontal
    for i=1:N
        for j=1:N-2
            if all(grid(i,j:j+2))
                blinkerCount=blinkerCount+1;
            end
        end
    end

    % Vertical
    for i=1:N-2
        for j=1:N
            if all(grid(i:i+2,j))
                blinkerCount=blinkerCount+1;
            end
        end
    end
    % Spaceships.
    glider = [0 1 0;
              0 0 1;
              1 1 1];
    gliderCount=0;
    for i=1:N-2
        for j=1:N-2
            B=grid(i:i+2,j:j+2);
            for k=0:3
                if isequal(B,rot90(glider,k))
                    gliderCount=gliderCount+1;
                end
            end
        end
    end
    imagesc(grid)
    colormap(gray)
    axis square off
    liveCells=sum(grid(:));
    title(sprintf(['Generation %d   Live=%d   ', ...
                   'Blocks=%d   Oscillators=%d   Spaceships=%d'], ...
                   step,liveCells,...
                   blockCount,...
                   blinkerCount,...
                   gliderCount), ...
                   'FontSize',14)
    drawnow
    pause(pauseTime)
    neighbors=conv2(double(grid),ones(3),'same')-grid;
    birth=(neighbors==3) & ~grid;
    survive=((neighbors==2) | (neighbors==3)) & grid;

    grid=birth | survive;
end