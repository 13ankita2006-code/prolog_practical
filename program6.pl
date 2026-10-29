% Directed graph
edge(a, b).
edge(a, c).
edge(b, d).
edge(b, e).
edge(c, f).
edge(d, g).
edge(e, g).
edge(f, g).

% Heuristic values
h(a, 7).
h(b, 6).
h(c, 4).
h(d, 4).
h(e, 2).
h(f, 3).
h(g, 0).

% Greedy Best-First Search
greedy(Start, Goal, Path) :-
    greedy_search([[Start]], Goal, RevPath),
    reverse(RevPath, Path).

greedy_search([[Goal|Rest]|_], Goal, [Goal|Rest]).

greedy_search([Path|Queue], Goal, Result) :-
    Path = [Current|_],
    findall(
        [Next|Path],
        (edge(Current, Next),
         \+ member(Next, Path)),
        NewPaths
    ),
    add_heuristics(NewPaths, Scored),
    append(Queue, Scored, Combined),
    keysort(Combined, Sorted),
    remove_scores(Sorted, NewQueue),
    greedy_search(NewQueue, Goal, Result).

add_heuristics([], []).

add_heuristics([[Node|Rest]|T], [H-[Node|Rest]|R]) :-
    h(Node, H),
    add_heuristics(T, R).

remove_scores([], []).

remove_scores([_-Path|T], [Path|R]) :-
    remove_scores(T, R).
