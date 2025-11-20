/* Facts */
road(montego_bay, falmouth, 35, paved, open).
road(falmouth, ocho_rios, 45, paved, open).
road(ocho_rios, port_antonio, 70, unpaved, open).
road(montego_bay, savanna_la_mar, 60, broken_cisterns, closed).

/* Rules */
connected(X, Y) :- road(X, Y, _, _, open).
connected(X, Y) :- road(Y, X, _, _, open).

/* Path-finding with criteria */
find_path(Start, End, Criteria, Path, Distance) :-
    dijkstra(Start, End, Criteria, Path, Distance).

/* Dijkstra implementation */
dijkstra(Start, End, Criteria, Path, Distance) :-
    % Your implementation here
    ...