% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Samuel Piña
%  Carnet: 23-10515
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Verdadero si Comprimida es la codificación por longitud de corridas de Lista.
comprimir([], []).
comprimir([X | Resto], Comprimida) :-
    comprimir_aux(Resto, X, 1, Comprimida).

% comprimir_aux(+Resto, +Actual, +Cuenta, ?Comprimida)
% Verdadero si Comprimida resulta de comprimir Resto llevando Cuenta apariciones consecutivas de Actual.
comprimir_aux([], Actual, Cuenta, [Actual-Cuenta]).
comprimir_aux([X | Resto], Actual, Cuenta, Comprimida) :-
    X == Actual,
    NuevaCuenta is Cuenta + 1,
    comprimir_aux(Resto, Actual, NuevaCuenta, Comprimida).
comprimir_aux([X | Resto], Actual, Cuenta, [Actual-Cuenta | RestoComprimida]) :-
    X \== Actual,
    comprimir_aux(Resto, X, 1, RestoComprimida).

% expandir(+Comprimida, ?Lista)
% Verdadero si Lista es la expansión de los pares Elemento-Cantidad de Comprimida, con cantidades positivas.
expandir([], []).
expandir([Elem-1 | RestoC], [Elem | RestoL]) :-
    expandir(RestoC, RestoL).
expandir([Elem-N | RestoC], [Elem | RestoL]) :-
    N > 1,
    N1 is N - 1,
    expandir([Elem-N1 | RestoC], RestoL).
