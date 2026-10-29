% Generate a solution
queens(Solution) :-
    Solution = [_, _, _, _],
    permutation([1,2,3,4], Solution),
    safe(Solution).

% Check all queens
safe([]).

safe([Q|Others]) :-
    safe(Others),
    no_attack(Q, Others, 1).

% Check diagonal attacks
no_attack(_, [], _).

no_attack(Q, [Q2|Others], Distance) :-
    Q =\= Q2,
    abs(Q-Q2) =\= Distance,
    NextDistance is Distance + 1,
    no_attack(Q, Others, NextDistance).
