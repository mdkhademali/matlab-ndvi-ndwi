% utils.m
% Utility functions (e.g., normalization)

function normImg = normalizeImage(img)
    normImg = (img - min(img(:))) / (max(img(:)) - min(img(:)));
end