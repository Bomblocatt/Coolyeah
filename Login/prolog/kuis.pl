% Soal 1 dan 3
nilai(m1, 0).
nilai(m2, 4).
nilai(m3, 6).

% Soal 2
pria(g1).
pria(g2).
pria(g3).
pria(g4).

ortu(g1, g2).
ortu(g2, g3).
ortu(g3, g4).

kakek(X, Y) :- ortu(X, Z), ortu(Z, Y), pria(X).