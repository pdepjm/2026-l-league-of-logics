% rol/2 campeon, rol

rol(drMundo, top).
rol(garen, top).
rol(akali, mid).
rol(zoe, mid).
rol(maestroYi, jg).
rol(rakan, supp).
rol(morgana, supp).
rol(vi, jg).
rol(jinx, adc).
rol(missFortune, adc).

vidaInicial(garen, 1100).
vidaInicial(drMundo, 1500).
vidaInicial(maestroYi, 800).
vidaInicial(vi, 850).
vidaInicial(jinx, 400).
vidaInicial(missFortune, 450).
vidaInicial(rakan, 1200).
vidaInicial(morgana, 600).
vidaInicial(zoe, 600).
vidaInicial(akali, 1010).

ataqueInicial(garen, 120).
ataqueInicial(drMundo, 110).
ataqueInicial(maestroYi, 180).
ataqueInicial(vi, 150).
ataqueInicial(jinx, 220).
ataqueInicial(missFortune, 200).
ataqueInicial(rakan, 50).
ataqueInicial(morgana, 80).
ataqueInicial(zoe, 150).
ataqueInicial(akali, 130). 


% esMuyTanque/1 campeon
esMuyTanque(Campeon):-
    vidaInicial(Campeon, Vida),
    Vida > 1000.

% esPeligroso/1 campeon
esPeligroso(Campeon):-
    ataqueInicial(Campeon, Ataque),
    Ataque > 50.

% estaRoto/1 campeon
estaRoto(maestroYi).

estaRoto(Campeon):-
    esPeligroso(Campeon),
    esMuyTanque(Campeon).

% dificilDeUsar/1 campeon
dificilDeUsar(Campeon):-
    rol(Campeon, _), % <- Generador, acota el universo
    not(estaRoto(Campeon)).

% estaDesbalanceado/1 rol
estaDesbalanceado(Rol):-
    rol(_, Rol),
    forall(rol(Campeon, Rol), estaRoto(Campeon)).

% otra forma menos declarativa

estaDesbalanceado2(Rol):-
    rol(_, Rol),
    not((
        rol(Campeon, Rol), 
        not(estaRoto(Campeon))
    )).

% not/1 y forall/2 no son inversibles!!1!!1

% doble/2 numero, resultado
doble(Numero, Resultado):-
    Resultado is Numero * 2.

% vidaEn/3 nivel, campeon, vidaFinal
vidaEn(Nivel, Campeon, VidaFinal):-
    vidaInicial(Campeon, VidaInicial),
    VidaFinal is Nivel * 100 + VidaInicial.

% ataqueEnNivel/3 nivel, campeon, ataqueFinal

ataqueEnNivel(Nivel, Campeon, AtaqueFinal):-
    ataqueInicial(Campeon, AtaqueInicial),
    AtaqueFinal is Nivel * AtaqueInicial.

% cantidadDe/2 rol, cantidad
cantidadDe(Rol, Cantidad):-
    rol(_, Rol),
    findall(Campeon, rol(Campeon, Rol), Campeones),
    length(Campeones, Cantidad).

% promedioVidaInicial/2 rol, promedioVida

promedioVidaInicial(Rol, Promedio):-
    rol(_, Rol),
    findall(Vida, vidaInicialDe(Rol, Vida), Vidas),
    promedio(Vidas, Promedio).

% vidaInicialDe/2 rol, vida
vidaInicialDe(Rol, Vida):-
    rol(Campeon, Rol),
    vidaInicial(Campeon, Vida).

% promedio/2 numeros, promedio
promedio(Numeros, Promedio):-
    sumlist(Numeros, Suma),
    length(Numeros, Cantidad),
    Promedio is Suma / Cantidad.