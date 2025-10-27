% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(sue, bob).
parent(joe, sam).
parent(sam, ana).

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

% 定义孙子/孙女关系规则（通过祖父）
grandson(X, Z) :-
    (grandfather(Z, X); grandmother(Z, X)),
    male(X).

granddaughter(X, Z) :-
    (grandfather(Z, X); grandmother(Z, X)),
    female(X).

% 定义祖孙关系规则（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

grandchild(X, Z) :-
    grandparent(Z, X).

% 定义男性和女性的示例事实（用于性别判断）
male(tom).
male(bob).
male(joe).
male(sam).

female(sue).
female(liz).
female(ana).