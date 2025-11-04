% База фактов о семье (Family facts database in Prolog)

% Мужчины (Men)
male(иван).
male(пётр).
male(андрей).
male(олег).
male(виктор).

% Женщины (Women)
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).

% Родители (Parents)
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(ольга, андрей).
parent(ольга, екатерина).
parent(андрей, олег).
parent(анна, олег).
parent(екатерина, татьяна).
parent(виктор, татьяна).

% Предикаты для определения отца и матери (Father and mother predicates)
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Предикаты для определения ребенка (Child predicates)
child(Child, Parent) :- parent(Parent, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).

% Предикаты для определения братьев и сестер (Siblings)
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Person, Sibling) :- male(Person), sibling(Person, Sibling).
sister(Person, Sibling) :- female(Person), sibling(Person, Sibling).

% Предикаты для определения дедушек и бабушек (Grandparents)
grandfather(Grandpa, Grandchild) :- male(Grandpa), parent(Grandpa, X), parent(X, Grandchild).
grandmother(Grandma, Grandchild) :- female(Grandma), parent(Grandma, X), parent(X, Grandchild).

% Предикаты для определения внуков и внучек (Grandchildren)
grandchild(Grandchild, Grandparent) :- parent(Parent, Grandchild), parent(Grandparent, Parent).