% Predicate to check if a number is even
is_even(N) :-
    N mod 2 =:= 0.

% Alternative predicate that works with both positive and negative numbers
is_even_alt(N) :-
    N mod 2 =:= 0 ; N mod 2 =:= -0.