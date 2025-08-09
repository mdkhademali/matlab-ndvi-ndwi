% visualize_map.m
% Load and display saved NDVI map image

imgPath = 'results/ndvi_maps/simulated_ndvi.png';

if exist(imgPath, 'file')
    ndviImg = imread(imgPath);
    figure;
    imshow(ndviImg);
    title('Loaded NDVI Map Image');
else
    disp('NDVI map image not found. Please run ndvi_calculation.m first.');
end