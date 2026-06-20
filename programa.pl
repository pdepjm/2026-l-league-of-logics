% Aquí va el código.
rol(mundo, top).
rol(garen, top).
rol(maestroYi, jg).
rol(vi, jg).
rol(jinx, adc).
rol(missFortune, adc).
rol(morgana, supp).
rol(rakan, supp).
rol(zoe, mid).
rol(akali, mid).

vidaInicial(garen, 1100).
vidaInicial(mundo, 1500).
vidaInicial(maestroYi, 800).
vidaInicial(vi, 850).
vidaInicial(jinx, 400).
vidaInicial(missFortune, 450).
vidaInicial(rakan, 1200).
vidaInicial(morgana, 600).
vidaInicial(zoe, 600).
vidaInicial(akali, 1010).

ataqueInicial(garen, 120).
ataqueInicial(mundo, 110).
ataqueInicial(maestroYi, 180).
ataqueInicial(vi, 150).
ataqueInicial(jinx, 220).
ataqueInicial(missFortune, 200).
ataqueInicial(rakan, 50).
ataqueInicial(morgana, 80).
ataqueInicial(zoe, 150).
ataqueInicial(akali, 130).

esMuyTanque(Campeon):-
    vidaInicial(Campeon, Vida),
    Vida > 1000.

esPeligroso(Campeon):-
    ataqueInicial(Campeon, Ataque),
    Ataque > 50.

estaRoto(maestroYi).

estaRoto(Campeon):-
    esPeligroso(Campeon),
    esMuyTanque(Campeon).

campeon(Campeon):-
    rol(Campeon, _).

esDificilDeUsar(Campeon):-
    campeon(Campeon),
    not(estaRoto(Campeon)).

algunoNoEstaRoto(Rol):-
    rol(Campeon, Rol), 
    not(estaRoto(Campeon)).

estaDesbalanceado2(Rol):-
    not((rol(Campeon, Rol), not(estaRoto(Campeon)))).

estaDesbalanceado(Rol):-
    rol(_, Rol),
    forall(rol(Campeon, Rol), estaRoto(Campeon)).

vidaSegunNivel(Campeon, Nivel, VidaEnNivel):-
    vidaInicial(Campeon, VidaInicial),
    VidaEnNivel is Nivel * 100 + VidaInicial.

ataqueSegunNivel(Campeon, Nivel, AtaqueEnNivel):-
    ataqueInicial(Campeon, AtaqueInicial),
    AtaqueEnNivel is Nivel * AtaqueInicial.

cantCampeonesDeUnRol(Rol, Cantidad):-
    rol(_, Rol),
    findall(Campeon, rol(Campeon, Rol), CampeonesConRol),
    length(CampeonesConRol, Cantidad).

promedioVidaInicial(Rol, Promedio):-
    rol(_, Rol),
    findall(Vida, (rol(Campeon, Rol), vidaInicial(Campeon, Vida)), VidasDeRol),
    sum_list(VidasDeRol, SumatoriaVidas),
    length(VidasDeRol, LongitudVidas),
    Promedio is SumatoriaVidas / LongitudVidas.

roles(Roles):-
    findall(Rol, rol(_, Rol), RolesConRepetidos),
    list_to_set(RolesConRepetidos, Roles).