% Ch15_sol4.
% Read image.
I=imread('brainMRI.png');
% Convert to grayscale if required
if size(I,3)==3
    G=rgb2gray(I);
else
    G=I;
end
% Segment brain.
brainMask=G>20;
brainMask=imfill(brainMask,'holes');
brainMask=bwareaopen(brainMask,500);
% Segment tumour (bright region).
tumourMask=G>180;
tumourMask=bwareaopen(tumourMask,100);
% Keep largest bright object.
CC=bwconncomp(tumourMask);
stats=regionprops(CC,'Area');
if ~isempty(stats)
    [~,idx]=max([stats.Area]);
    tumourMask=false(size(tumourMask));
    tumourMask(CC.PixelIdxList{idx})=true;
end
% Areas.
brainArea=sum(brainMask(:));
tumourArea=sum(tumourMask(:));
percentageTumour=100*tumourArea/brainArea;
fprintf('Brain area   = %d pixels\n',brainArea);
fprintf('Tumour area  = %d pixels\n',tumourArea);
fprintf('Tumour %% area = %.2f %%\n',percentageTumour);
% Display results
figure
subplot(1,3,1)
imshow(G,[])
title('Original MRI')
subplot(1,3,2)
imshow(brainMask)
title('Brain Region')
subplot(1,3,3)
imshow(G,[])
hold on
visboundaries(tumourMask,'Color','r','LineWidth',1)
title(sprintf('Tumour = %.2f%% of Brain',percentageTumour))