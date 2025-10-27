% База фактов о семье (Family facts database in Prolog)

% Мужчины (Males)
male(igor).
male(sergey).
male(alexander).
male(dmitry).
male(pavel).

% Женщины (Females)
female(anna).
female(maria).
female(ekaterina).
female(olga).
female(natalia).

% Родительские отношения (Parent relationships)
parent(igor, sergey).      % Игорь - отец Сергея (Igor is father of Sergey)
parent(anna, sergey).      % Анна - мать Сергея (Anna is mother of Sergey)
parent(igor, ekaterina).   % Игорь - отец Екатерины (Igor is father of Ekaterina)
parent(anna, ekaterina).   % Анна - мать Екатерины (Anna is mother of Ekaterina)
parent(sergey, dmitry).    % Сергей - отец Дмитрия (Sergey is father of Dmitry)
parent(maria, dmitry).     % Мария - мать Дмитрия (Maria is mother of Dmitry)
parent(sergey, natalia).   % Сергей - отец Натальи (Sergey is father of Natalia)
parent(maria, natalia).    % Мария - мать Натальи (Maria is mother of Natalia)
parent(alexander, pavel).  % Александр - отец Павла (Alexander is father of Pavel)
parent(olga, pavel).       % Ольга - мать Павла (Olga is mother of Pavel)

% Супружеские отношения (Marriage relationships)
spouse(igor, anna).
spouse(anna, igor).
spouse(sergey, maria).
spouse(maria, sergey).
spouse(alexander, olga).
spouse(olga, alexander).

% Правила для определения отношений (Rules to determine relationships)

% Мать - это женщина, которая является родителем
mother(Mother, Child) :- 
    parent(Mother, Child), 
    female(Mother).

% Отец - это мужчина, которая является родителем
father(Father, Child) :- 
    parent(Father, Child), 
    male(Father).

% Ребенок - это тот, у кого есть родитель
child(Child, Parent) :- 
    parent(Parent, Child).

% Сын - это мужчина, который является ребенком
son(Son, Parent) :- 
    child(Son, Parent), 
    male(Son).

% Дочь - это женщина, которая является ребенком
daughter(Daughter, Parent) :- 
    child(Daughter, Parent), 
    female(Daughter).

% Брат - это мужчина, у которого тот же родитель
brother(Brother, Person) :- 
    male(Brother), 
    parent(Parent, Brother), 
    parent(Parent, Person), 
    Brother \= Person.

% Сестра - это женщина, у которой тот же родитель
sister(Sister, Person) :- 
    female(Sister), 
    parent(Parent, Sister), 
    parent(Parent, Person), 
    Sister \= Person.

% Дедушка - это отец родителя
grandfather(Grandfather, Grandchild) :- 
    father(Grandfather, Parent), 
    parent(Parent, Grandchild).

% Бабушка - это мать родителя
grandmother(Grandmother, Grandchild) :- 
    mother(Grandmother, Parent), 
    parent(Parent, Grandchild).

% Сводный брат или сестра (не реализовано в этой базе, так как все дети имеют общих родителей в примерах)