% Ch15_sol2.
% Read image. The file raccoon.png is in the data folder.
I=imread('raccoon.png');
% Convert to HSV.
HSV=rgb2hsv(I);
H=HSV(:,:,1);
S=HSV(:,:,2);
V=HSV(:,:,3);
% Define green pixels.
greenMask=(H>0.20 & H<0.50) & S>0.20 & V>0.20;
% Calculate percentage.
numGreenPixels=sum(greenMask(:));
numPixels=numel(greenMask);
greenPercentage=100*numGreenPixels/numPixels;
fprintf('Green pixels = %d\n',numGreenPixels);
fprintf('Total pixels = %d\n',numPixels);
fprintf('Percentage green = %.2f%%\n',greenPercentage);
% Display results
figure
subplot(1,2,1)
imshow(I)
title('Original Image')
subplot(1,2,2)
imshow(greenMask)
title(sprintf('Green Area = %.2f%%',greenPercentage))