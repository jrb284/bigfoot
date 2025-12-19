function [imageWidth,imageHeight] = drawBackground (imageName)

 % remove all figures
  clf;

  % create a figure
  figure(1);

 % read image
  image = imread(imageName);
  [imageWidth,imageHeight,colorBands]= size(image);

  % display image
  imshow(imageName);

  %make the image full screen
  set(gca, "position", [0 0 1 1]);  % make the axes fill the figure
  set(gcf, "units", "normalized", "outerposition", [0 0 1 1]);

  set(gcf,"KeyPressFcn", @(src,event)keyPress(src,event));


endfunction
