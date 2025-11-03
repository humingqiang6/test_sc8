% 定义父子/父女关系的事实
parent(tom, bob).
parent(tom, liz).
parent(bob, pat).
parent(bob, jim).
parent(pat, ann).
parent(pat, ben).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系规则（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性
male(tom).
male(bob).
male(jim).
male(ben).

% 定义女性
female(liz).
female(pat).
female(ann).