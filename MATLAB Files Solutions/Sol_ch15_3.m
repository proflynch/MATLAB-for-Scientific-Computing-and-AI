% Ch15_sol3.
% Read image.
I=imread('vessels.png');
% Convert to grayscale if necessary.
if size(I,3)==3
    I=rgb2gray(I);
end
% Threshold image.
BW=imbinarize(I);
% Remove small noise.
BW=bwareaopen(BW,20);
% Skeletonize.
SK=bwskel(BW);
% Display skeleton
figure
imshow(SK)
title('Skeletonised Vessel Network')
% Total vessel length in pixels
totalLength_pixels=sum(SK(:));
fprintf('Total vessel length = %d pixels\n', ...
    totalLength_pixels);
% Convert to physical units if calibration known
% Example: 1 pixel = 5 microns
pixelSize=5;   % microns/pixel
totalLength_microns=totalLength_pixels*pixelSize;
fprintf('Total vessel length = %.2f microns\n', ...
    totalLength_microns);