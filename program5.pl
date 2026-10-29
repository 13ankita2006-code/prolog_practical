% Facts: student marks
marks(ankita, 85).
marks(rahul, 65).
marks(priya, 35).
marks(amit, 90).
marks(neha, 50).

% Rules for classification
topper(Student) :-
    marks(Student, Score),
    Score >= 75.

average(Student) :-
    marks(Student, Score),
    Score >= 40,
    Score < 75.

fail(Student) :-
    marks(Student, Score),
    Score < 40.
