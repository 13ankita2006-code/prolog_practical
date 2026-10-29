% Weighted graph
edge(a, b, 1).
edge(a, c, 4).
edge(b, d, 2).
edge(b, e, 5).
edge(c, f, 2).
edge(d, g, 5).
edge(e, g, 1).
edge(f, g, 3).

% Heuristic values
h(a, 7).
h(b, 6).
h(c, 4).
h(d, 4).
h(e, 1).
h(f, 3).
h(g, 0).

% Bidirectional edges
connected(X, Y, C) :-
    edge(X, Y, C).

connected(X, Y, C) :-
    edge(Y, X, C).

% A* Search
astar(Start, Goal, Path, Cost) :-
    h(Start, H),
    astar_search([H-[0,[Start]]], Goal, RevPath, Cost),
    reverse(RevPath, Path).

% Goal reached
astar_search([_-[Cost,[Goal|Rest]]|_],
             Goal, [Goal|Rest], Cost).

% Expand current node
astar_search([_-[G,[Current|Rest]]|Queue],
             Goal, Path, FinalCost) :-
    findall(
        F-[NewG,[Next,Current|Rest]],
        (
            connected(Current, Next, StepCost),
            \+ member(Next, [Current|Rest]),
            NewG is G + StepCost,
            h(Next, H),
            F is NewG + H
        ),
        NewEntries
    ),
    append(Queue, NewEntries, Combined),
    keysort(Combined, Sorted),
    astar_search(Sorted, Goal, Path, FinalCost).
