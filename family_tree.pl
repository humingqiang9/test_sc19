% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(олег).
male(виктор).
male(михаил).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(дарья).
female(светлана).

% Родители и дети
% Иван и Мария - родители Петра
parent(иван, пётр).
parent(мария, пётр).
parent(иван, анна).
parent(мария, анна).

% Олег и Екатерина - родители Дарьи
parent(олег, дарья).
parent(екатерина, дарья).

% Андрей и Ольга - родители Виктора
parent(андрей, виктор).
parent(ольга, виктор).

% Петру и Анне - родители Михаила
parent(пётр, михаил).
parent(анна, михаил).

% Браки
married(иван, мария).
married(олег, екатерина).
married(андрей, ольга).
married(пётр, анна).

% Правила для определения родственных связей
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- male(GF), grandparent(GF, GC).
grandmother(GM, GC) :- female(GM), grandparent(GM, GC).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).