-module(double_580764a0_53fb_470d_87ca_a325d83d6452).
-export([double/1]).

%% Doubles a number
double(Number) when is_number(Number) ->
    Number * 2.
