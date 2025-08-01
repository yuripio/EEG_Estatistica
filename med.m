function [media] = med(data)

media = [];
    for i = 1:10
        cel = cell2mat(data(i));
        media(:,:,i) = mean(cel, 3);
    end
    
end

