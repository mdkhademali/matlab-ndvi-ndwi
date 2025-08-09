% ndvi_calculation.m
% Simulated Red and NIR band data for NDVI calculation and visualization

% Simulate Red and NIR bands data
rows = 100; cols = 100;
red = rand(rows, cols) * 100 + 100; % Red band values between 100-200
nir = rand(rows, cols) * 100 + 150; % NIR band values between 150-250

% Calculate NDVI
ndvi = (nir - red) ./ (nir + red);

% Replace NaN with zero
ndvi(isnan(ndvi)) = 0;

% Display NDVI map
figure;
imagesc(ndvi);
colormap(jet); colorbar;
caxis([-1 1]);
title('Simulated NDVI Map');

% Simple vegetation classification based on NDVI thresholds
veg_class = zeros(rows, cols);
veg_class(ndvi > 0.5) = 3;          % High vegetation
veg_class(ndvi > 0 & ndvi <= 0.5) = 2; % Moderate vegetation
veg_class(ndvi <= 0) = 1;           % Low or no vegetation

% Display vegetation classification map
figure;
imagesc(veg_class);
colormap([0.6 0.3 0; 0.9 0.9 0; 0 0.8 0]); % Brown, Yellow, Green
colorbar('Ticks',[1 2 3],'TickLabels',{'Low','Moderate','High'});
title('Vegetation Classification Map');

% Save NDVI map image (make sure 'results/ndvi_maps/' folder exists)
imwrite(mat2gray(ndvi), 'results/ndvi_maps/simulated_ndvi.png');