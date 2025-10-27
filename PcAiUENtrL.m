function avg = calculate_average(arr)
% This function calculates the average of an array
% Input: arr - numeric array
% Output: avg - average value

if isempty(arr)
    avg = 0;
else
    avg = sum(arr) / length(arr);
end
end