% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Samuel Piña
%  Carnet: 23-10515
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(?Profesor, ?Estudiante)
% Verdadero si el Profesor ha dictado una materia que curse el Estudiante.
profesor_de(Profesor, Estudiante) :-
    dicta(Profesor, Materia), 
    cursa(Estudiante, Materia).

% aprobado(?Estudiante, ?Materia)
% Verdadero si el Estudiante tiene una nota de 50 o más en la materia.
aprobado(Estudiante, Materia) :-
    cursa(Estudiante, Materia), 
    nota(Estudiante, Materia, Nota),
    Nota >= 50.

% aplazado(?Estudiante)
% Verdadero si el Estudiante tiene una nota menor a 50 en alguna materia.
aplazado(Estudiante) :-
    cursa(Estudiante, Materia), 
    nota(Estudiante, Materia, Nota),
    Nota < 50.

% aprobo_todas(?Estudiante, +Materias)
% Verdadero si el estudiante aprobó todas las materias de la lista.
aprobo_todas(_, []).
aprobo_todas(Estudiante, [M | Resto]) :-
    aprobado(Estudiante, M), % Reusamos el predicado que ya creamos
    aprobo_todas(Estudiante, Resto).

% puede_inscribir(?Estudiante, ?Materia)
% Verdadero si Materia tiene requisitos registrados y Estudiante los aprobó todos.
puede_inscribir(Estudiante, Materia) :-
    requisitos(Materia, Materias),
    aprobo_todas(Estudiante, Materias).

% companeros(?E1, ?E2)
% Verdadero si E1 y E2 son estudiantes distintos que cursan o cursaron una misma materia.
companeros(Estudiante1, Estudiante2) :-
    cursa(Estudiante1, Materia),
    cursa(Estudiante2, Materia),
    Estudiante1 \== Estudiante2.