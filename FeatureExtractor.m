function [keypoints, descriptors] = FeatureExtractor(img_scales)
    keypoints = [];
    descriptors = [];
    
    for s = 1:length(img_scales)
        I = img_scales{s};
        % 1. Detect Harris Corners at this scale
        corners = corner(I, 'Harris', 100); % Top 100 points
        
        % 2. Describe each point
        for i = 1:size(corners, 1)
            x = corners(i, 2);
            y = corners(i, 1);
            
            % Boundary check for 16x16 window
            if x > 8 && y > 8 && x < size(I,1)-8 && y < size(I,2)-8
                % Get neighborhood
                patch = I(x-7:x+8, y-7:y+8);
                [Gmag, Gdir] = imgradient(patch);
                
                % Simplified Descriptor: Histogram of Gradients (8 bins)
                h = histcounts(Gdir, -180:45:180); 
                
                % Store: [row, col, scale_index]
                keypoints = [keypoints; x, y, s];
                descriptors = [descriptors; h / norm(h)]; % Normalize
            end
        end
    end
end