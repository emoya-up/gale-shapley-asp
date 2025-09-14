#const size=4.
p(1..size).
r(1..size).

propose(P, R) :- preference_p(P, X, R).
{accept(R, P1)} :- propose(P1, R), preference_r(R, X, P1).
taken(P), taken(R) :- accept(R, P).

:- accept(R, P1), preference_r(R, A, P1), preference_r(R, B, P2), B < A.
:- #count{R : accept(R, P)} < size.

#show accept/2.