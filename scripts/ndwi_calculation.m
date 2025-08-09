% ndwi_calculation.m
% Simulated Green and NIR bands for NDWI calculation and visualization

% Generate simulated data
rows = 100; cols = 100;
green = rand(rows, cols) * 100 + 100; % Green band (100-200)
nir = rand(rows, cols) * 100 + 150;   % NIR band (150-250)

% Calculate NDWI
ndwi = (green - nir) ./ (green + nir);

% Replace NaN with zero
ndwi(isnan(ndwi)) = 0;

% Display NDWI map
figure;
imagesc(ndwi);
colormap(winter); colorbar;   % winter colormap is blueish-greenish, water related
caxis([-1 1]);
title('Simulated NDWI Map');

% Simple water classification based on NDWI threshold
water_mask = ndwi > 0; % NDWI > 0 generally indicates water presence

% Display water mask map
figure;
imagesc(water_mask);
colormap([1 1 1; 0 0 1]); % White = no water, Blue = water
colorbar('Ticks',[0 1],'TickLabels',{'No Water','Water'});
title('Water Mask Map (NDWI > 0)');

% Save NDWI image (make sure results/ndwi_maps/ folder exists)
imwrite(mat2gray(ndwi), 'results/ndwi_maps/simulated_ndwi.png');