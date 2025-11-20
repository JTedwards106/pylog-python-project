/* ========================================
   RURAL ROAD NETWORK - PATH FINDING SYSTEM
   ======================================== */

/* ========================================
   FACTS: Road Network Data
   road(Source, Destination, Distance, Type, Status)
   ======================================== */

/* Sample Jamaican Rural Road Network */
road(montego_bay, falmouth, 35, paved, open).
road(falmouth, ocho_rios, 45, paved, open).
road(ocho_rios, port_antonio, 70, unpaved, open).
road(ocho_rios, kingston, 85, paved, open).
road(montego_bay, savanna_la_mar, 60, broken_cisterns, closed).
road(savanna_la_mar, black_river, 25, unpaved, open).
road(black_river, mandeville, 40, paved, open).
road(mandeville, kingston, 100, paved, open).
road(falmouth, alexandria, 20, deep_potholes, open).
road(alexandria, mandeville, 55, unpaved, open).
road(port_antonio, morant_bay, 45, paved, open).
road(morant_bay, kingston, 35, paved, open).

/* Bidirectional roads - make roads work both ways */
connected(X, Y, Distance, Type, Status) :- road(X, Y, Distance, Type, Status).
connected(X, Y, Distance, Type, Status) :- road(Y, X, Distance, Type, Status).

/* ========================================
   CRITERIA FILTERING
   ======================================== */

/* Check if road meets criteria */
meets_criteria(_, _, _, _, shortest_distance).  % Accept all roads for shortest

meets_criteria(_, _, Type, Status, avoid_unpaved) :-
    Status = open,
    Type \= unpaved.

meets_criteria(_, _, _, Status, avoid_closed) :-
    Status = open.

meets_criteria(_, _, Type, Status, avoid_cisterns) :-
    Status = open,
    Type \= broken_cisterns.

meets_criteria(_, _, Type, Status, avoid_potholes) :-
    Status = open,
    Type \= deep_potholes.

meets_criteria(_, _, Type, Status, paved_only) :-
    Status = open,
    Type = paved.

/* ========================================
   DIJKSTRA'S ALGORITHM
   ======================================== */

/* Main entry point for Dijkstra */
dijkstra(Start, End, Criteria, Path, TotalDistance) :-
    dijkstra_search([[0, Start, [Start]]], End, Criteria, [], Path, TotalDistance).

/* Base case: reached destination */
dijkstra_search([[Distance, Node, Path]|_], Node, _, _, ReversedPath, Distance) :-
    reverse(Path, ReversedPath).

/* Recursive case: explore neighbors */
dijkstra_search([[CurrentDist, Current, Path]|Rest], End, Criteria, Visited, FinalPath, FinalDist) :-
    Current \= End,
    findall(
        [NewDist, Neighbor, [Neighbor|Path]],
        (
            connected(Current, Neighbor, EdgeDist, Type, Status),
            meets_criteria(Current, Neighbor, Type, Status, Criteria),
            \+ member(Neighbor, Path),  % Avoid cycles
            \+ member(Neighbor, Visited),
            NewDist is CurrentDist + EdgeDist
        ),
        Neighbors
    ),
    append(Rest, Neighbors, NewQueue),
    sort(NewQueue, SortedQueue),  % Sort by distance (priority queue)
    dijkstra_search(SortedQueue, End, Criteria, [Current|Visited], FinalPath, FinalDist).

/* ========================================
   BREADTH-FIRST SEARCH (BFS)
   ======================================== */

bfs(Start, End, Criteria, Path, TotalDistance) :-
    bfs_search([[Start, [Start], 0]], End, Criteria, Path, TotalDistance).

/* Base case: found destination */
bfs_search([[Node, Path, Distance]|_], Node, _, ReversedPath, Distance) :-
    reverse(Path, ReversedPath).

/* Recursive case */
bfs_search([[Current, Path, CurrentDist]|Rest], End, Criteria, FinalPath, FinalDist) :-
    Current \= End,
    findall(
        [Neighbor, [Neighbor|Path], NewDist],
        (
            connected(Current, Neighbor, EdgeDist, Type, Status),
            meets_criteria(Current, Neighbor, Type, Status, Criteria),
            \+ member(Neighbor, Path),
            NewDist is CurrentDist + EdgeDist
        ),
        Neighbors
    ),
    append(Rest, Neighbors, NewQueue),
    bfs_search(NewQueue, End, Criteria, FinalPath, FinalDist).

/* ========================================
   DEPTH-FIRST SEARCH (DFS)
   ======================================== */

dfs(Start, End, Criteria, Path, TotalDistance) :-
    dfs_search(Start, End, Criteria, [Start], 0, Path, TotalDistance).

/* Base case */
dfs_search(Node, Node, _, Path, Distance, ReversedPath, Distance) :-
    reverse(Path, ReversedPath).

/* Recursive case */
dfs_search(Current, End, Criteria, Visited, CurrentDist, Path, TotalDist) :-
    connected(Current, Next, EdgeDist, Type, Status),
    meets_criteria(Current, Next, Type, Status, Criteria),
    \+ member(Next, Visited),
    NewDist is CurrentDist + EdgeDist,
    dfs_search(Next, End, Criteria, [Next|Visited], NewDist, Path, TotalDist).

/* ========================================
   A* ALGORITHM (with heuristic)
   ======================================== */

/* Heuristic: estimated distance (simplified - you can improve this) */
heuristic(_, _, 0).  % Simple heuristic - can be enhanced with coordinates

/* A* main entry */
astar(Start, End, Criteria, Path, TotalDistance) :-
    heuristic(Start, End, H),
    astar_search([[H, 0, Start, [Start]]], End, Criteria, [], Path, TotalDistance).

/* Base case */
astar_search([[_, Distance, Node, Path]|_], Node, _, _, ReversedPath, Distance) :-
    reverse(Path, ReversedPath).

/* Recursive case */
astar_search([[_, CurrentDist, Current, Path]|Rest], End, Criteria, Visited, FinalPath, FinalDist) :-
    Current \= End,
    findall(
        [F, NewDist, Neighbor, [Neighbor|Path]],
        (
            connected(Current, Neighbor, EdgeDist, Type, Status),
            meets_criteria(Current, Neighbor, Type, Status, Criteria),
            \+ member(Neighbor, Path),
            \+ member(Neighbor, Visited),
            NewDist is CurrentDist + EdgeDist,
            heuristic(Neighbor, End, H),
            F is NewDist + H
        ),
        Neighbors
    ),
    append(Rest, Neighbors, NewQueue),
    sort(NewQueue, SortedQueue),
    astar_search(SortedQueue, End, Criteria, [Current|Visited], FinalPath, FinalDist).

/* ========================================
   UNIFIED PATH-FINDING INTERFACE
   ======================================== */

/* Main predicate called from Python */
find_path(Start, End, Algorithm, Criteria, Path, Distance) :-
    (Algorithm = dijkstra ->
        dijkstra(Start, End, Criteria, Path, Distance)
    ; Algorithm = bfs ->
        bfs(Start, End, Criteria, Path, Distance)
    ; Algorithm = dfs ->
        dfs(Start, End, Criteria, Path, Distance)
    ; Algorithm = astar ->
        astar(Start, End, Criteria, Path, Distance)
    ;
        write('Invalid algorithm'), fail
    ).

/* ========================================
   UTILITY PREDICATES
   ======================================== */

/* Calculate travel time based on road type */
travel_time(Distance, paved, Time) :- Time is Distance / 60.  % 60 km/h
travel_time(Distance, unpaved, Time) :- Time is Distance / 30.  % 30 km/h
travel_time(Distance, broken_cisterns, Time) :- Time is Distance / 20.  % 20 km/h
travel_time(Distance, deep_potholes, Time) :- Time is Distance / 25.  % 25 km/h

/* Get total travel time for a path */
calculate_travel_time([], 0).
calculate_travel_time([_], 0).
calculate_travel_time([A, B|Rest], TotalTime) :-
    connected(A, B, Distance, Type, _),
    travel_time(Distance, Type, Time),
    calculate_travel_time([B|Rest], RestTime),
    TotalTime is Time + RestTime.

/* Display path with details */
display_path([]).
display_path([Node]) :- 
    format('  -> ~w (Destination)~n', [Node]).
display_path([A, B|Rest]) :-
    connected(A, B, Distance, Type, Status),
    format('  -> ~w to ~w: ~w km (~w, ~w)~n', [A, B, Distance, Type, Status]),
    display_path([B|Rest]).

/* Check if path exists */
path_exists(Start, End, Criteria) :-
    find_path(Start, End, dijkstra, Criteria, _, _).

/* ========================================
   ADMIN FUNCTIONS
   ======================================== */

/* Add new road (for Python to call) */
add_road(Source, Dest, Distance, Type, Status) :-
    assertz(road(Source, Dest, Distance, Type, Status)).

/* Update road status */
update_road_status(Source, Dest, NewStatus) :-
    retract(road(Source, Dest, Distance, Type, _)),
    assertz(road(Source, Dest, Distance, Type, NewStatus)).

/* List all roads */
list_all_roads :-
    forall(
        road(Source, Dest, Distance, Type, Status),
        format('~w -> ~w: ~w km (~w, ~w)~n', [Source, Dest, Distance, Type, Status])
    ).