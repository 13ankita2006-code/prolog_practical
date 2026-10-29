% Neighbor relationships
neighbor(a, b).
neighbor(a, c).
neighbor(b, d).
neighbor(b, e).
neighbor(c, f).
neighbor(d, g).
neighbor(e, g).
neighbor(f, g).

% Evaluation values
value(a, 1).
value(b, 3).
value(c, 2).
value(d, 5).
value(e, 4).
value(f, 6).
value(g, 8).

% Hill Climbing
hill_climb(Start, Final) :-
    value(Start, CurrentValue),
    findall(
        V-Next,
        (neighbor(Start, Next),
         value(Next, V),
         V > CurrentValue),
        Candidates
    ),
    ( Candidates = [] ->
        Final = Start
    ;
        keysort(Candidates, Sorted),
        last(Sorted, _-Best),
        hill_climb(Best, Final)
    ).
