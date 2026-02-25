% --------------------
% Gender Facts
% --------------------

male(john).
male(paul).
male(mike).
male(david).

female(mary).
female(lisa).
female(anna).
female(susan).
female(kate).

% --------------------
% Parent Facts
% --------------------

parent(john, paul).
parent(mary, paul).

parent(john, lisa).
parent(mary, lisa).

parent(paul, mike).
parent(susan, mike).

parent(paul, anna).
parent(susan, anna).

parent(lisa, david).

parent(david, kate).

% --------------------
% Family Rules
% --------------------

child(X, Y) :-
    parent(Y, X).

grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

cousin(X, Y) :-
    parent(A, X),
    parent(B, Y),
    sibling(A, B),
    X \= Y.

% --------------------
% Descendant Rule
% --------------------

% Base case (direct child)
descendant(X, Y) :-
    parent(Y, X).

% Recursive case (deeper generations)
descendant(X, Y) :-
    parent(Z, X),
    descendant(Z, Y).