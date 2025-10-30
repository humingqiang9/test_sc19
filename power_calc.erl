-module(power_calc).
-export([power/2]).

%% Función recursiva para calcular N^P
power(_, 0) ->
    1;
power(N, P) when P > 0 ->
    N * power(N, P - 1);
power(N, P) when P < 0 ->
    1 / power(N, -P).