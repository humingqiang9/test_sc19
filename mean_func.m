function result = mean_func(input_array)
% This function calculates the mean of an input array
% Input: input_array - numeric array
% Output: result - mean value of the array

if isempty(input_array)
    result = 0; % Return 0 for empty array
else
    result = sum(input_array) / length(input_array);
end
end