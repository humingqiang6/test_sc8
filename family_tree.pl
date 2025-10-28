% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(clara).
female(diana).
female(elena).

% Родители (parent/2: parent(родитель, ребенок))
parent(alex, bob).
parent(alex, clara).
parent(anna, bob).
parent(anna, clara).
parent(bob, david).
parent(bob, elena).
parent(beth, david).
parent(beth, elena).
parent(charlie, edward).

% Браки (married/2)
married(alex, anna).
married(anna, alex).
married(bob, beth).
married(beth, bob).

% Правила (Rules)

% Родитель
parent(X, Y) :- father(X, Y); mother(X, Y).

% Отец
father(X, Y) :- male(X), parent(X, Y).

% Мать
mother(X, Y) :- female(X), parent(X, Y).

% Ребенок
child(X, Y) :- parent(Y, X).

% Сын
son(X, Y) :- male(X), parent(Y, X).

% Дочь
daughter(X, Y) :- female(X), parent(Y, X).

% Брат
brother(X, Y) :- male(X), father(Z, X), father(Z, Y), X \= Y.

% Сестра
sister(X, Y) :- female(X), father(Z, X), father(Z, Y), X \= Y.

% Дедушка
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).

% Бабушка
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Двоюродный брат/сестра
cousin(X, Y) :- parent(Z, X), parent(W, Y), (brother(Z, W); sister(Z, W)).