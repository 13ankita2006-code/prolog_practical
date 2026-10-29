% Goal: exactly 2 litres in the 4-litre jug
goal(state(2, _)).

% Fill the 4-litre jug
move(state(X, Y), state(4, Y)) :-
    X < 4.

% Fill the 3-litre jug
move(state(X, Y), state(X, 3)) :-
    Y < 3.

% Empty the 4-litre jug
move(state(X, Y), state(0, Y)) :-
    X > 0.

% Empty the 3-litre jug
move(state(X, Y), state(X, 0)) :-
    Y > 0.

% Pour from 4-litre jug to 3-litre jug
move(state(X, Y), state(NX, NY)) :-
    X > 0,
    Y < 3,
    Transfer is min(X, 3-Y),
    NX is X-Transfer,
    NY is Y+Transfer.

% Pour from 3-litre jug to 4-litre jug
move(state(X, Y), state(NX, NY)) :-
    Y > 0,
    X < 4,
    Transfer is min(Y, 4-X),
    NX is X+Transfer,
    NY is Y-Transfer.

% Depth-first state-space search
solve(State, _, [State]) :-
    goal(State).

solve(State, Visited, [State|Path]) :-
    move(State, Next),
    \+ member(Next, Visited),
    solve(Next, [Next|Visited], Path).

water_jug(Path) :-
    solve(state(0,0), [state(0,0)], Path).
