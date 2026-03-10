function scales = ScaleSpace(img, num_levels, sigma_base)
    % Converts image to double and grayscale
    if size(img, 3) == 3
        img = rgb2gray(im2double(img));
    else
        img = im2double(img);
    end
    
    scales = cell(1, num_levels);
    for i = 1:num_levels
        % Increase sigma exponentially for each level
        sigma = sigma_base * (1.5^(i-1));
        scales{i} = imgaussfilt(img, sigma);
    end
end