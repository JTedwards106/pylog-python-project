/* ========================================
   RURAL ROAD NETWORK - PATH FINDING SYSTEM
   ======================================== */

/* ========================================
   FACTS: Road Network Data
   road(Source, Destination, Distance, Type, Status)
   ======================================== */

/* Sample Jamaican Rural Road Network */
road(silverstone_basic, portmore_pines, 0.044, paved, open).
road(portmore_park, newland, 0.654, paved, open).
road(portmore_park, silverstone_basic, 0.2, paved, open).
road(silverstone_basic, silverstone, 0.106, paved, open).
road(silverstone, country_club_two, 0.127, paved, open).
road(country_club_two, silverstone_basic, 0.6, paved, open).
road(neighbourhood_area, marlin_avenue, 0.281, paved, open).
road(neighbourhood_area, gore_tuca, 0.8, paved, open).
road(marlin_avenue, braeton_primary_and_junior_high, 0.475, paved, open).
road(gregory_park_primary_school, gregory_park, 0.103, paved, open).
road(rosemary_castle_newland, west_cumberland, 0.43, broken_cisterns, closed).
road(rosemary_castle_newland, newland_community_center, 0.056, paved, open).
road(cedar_manor, cedar_grove, 0.15, deep_potholes, open).
road(meadowvale, cedar_grove, 0.251, paved, open).
road(meadowvale, gregory_park_primary_school, 0.115, paved, open).
road(cedar_grove_academy, cedar_grove, 0.057, paved, open).
road(christian_pen, gregory_park_primary_school, 0.358, paved, open).
road(christian_pen, cedar_grove, 0.122, paved, open).
road(west_sabina_2_west, west_chedwin_3_west, 0.314, paved, open).
road(calder_6_east, neighbourhood_area, 0.181, paved, open).
road(calder_6_east, east_queens_park, 0.352, deep_potholes, open).
road(east_chedwin_3_east, gore_tuca, 0.183, paved, open).
road(east_chedwin_3_east, east_sabina_2_east, 0.317, paved, open).
road(marine_park, marine_park_community_centre, 0.23, paved, open).
road(marine_park, braeton_1_and_2, 0.285, paved, open).
road(port_henderson_primary_school, westbay, 0.721, paved, open).
road(westbay, port_henderson, 0.137, deep_potholes, open).
road(waterford_primary_school, waterford_primary, 0.075, paved, open).
road(waterford_primary_school, waterford, 0.312, paved, open).
road(epsom_8_west, sandown_park, 0.105, paved, open).
road(sandown_park_3_north, epsom_8_west, 0.05, paved, open).
road(ascot_high_school, sandown_park, 0.153, broken_cisterns, open).
road(ascot_high_school, ascot_primary_school, 0.224, paved, open).
road(ascot_primary_school, sandown_park, 0.41, paved, open).
road(rehoboth_basic, south_borough_primary, 0.221, paved, open).
road(portsmouth, passage_fort, 0.144, paved, open).
road(portsmouth, waterford_police_station, 0.38, paved, open).
road(waterford_police_station, passage_fort, 0.282, paved, closed).
road(hamilton_gardens, gregory_park, 0.05, paved, open).
road(waterford_high, waterford_high_school, 0.197, paved, open).
road(waterford_high, portsmouth_basic, 0.801, deep_potholes, open).
road(portmore_resilience_park_under_construction, passage_fort, 0.051, broken_cisterns, open).
road(passage_fort, westchester, 0.242, paved, open).
road(portmore_resilience_park_under_construction, bridgeport, 0.29, paved, open).
road(portmore_resilience_park_under_construction, westchester, 0.055, broken_cisterns, open).
road(bridgeport, westchester, 0.335, paved, open).
road(portmore_resilience_park_under_construction, garveymeade, 0.142, broken_cisterns, open).
road(westchester, garveymeade, 0.054, paved, open).
road(edgewater, portmore_missionary_preparatory_school, 0.359, paved, open).
road(west_queens_park_5_west, belmont_park_primary, 0.109, paved, open).
road(belmont_park_primary, west_kensington_4_west, 0.313, paved, open).
road(east_queens_park_5_east, greater_portmore, 0.081, paved, open).
road(east_queens_park_5_east, east_queens_park, 0.094, paved, open).
road(east_queens_park, greater_portmore, 0.199, broken_cisterns, open).
road(west_queens_park_5_west, greater_portmore, 0.122, paved, open).
road(west_queens_park_5_west, west_kensington_4_west, 0.151, paved, open).
road(kensington_primary, west_chedwin_3_west, 0.054, paved, open).
road(greater_portmore, kensington_primary, 0.137, paved, open).
road(east_queens_park_5_east, kensington_primary, 0.134, paved, open).
road(west_chedwin_3_west, west_kensington_4_west, 0.153, paved, open).
road(greater_portmore_primary_school, west_sabina_2_west, 0.17, paved, open).
road(greater_portmore_high, west_sabina_2_west, 0.169, paved, open).
road(greater_portmore, west_kensington_4_west, 0.075, paved, open).
road(east_queens_park_5_east, calder_6_east, 0.314, paved, open).
road(east_queens_park_5_east, gore_tuca, 0.157, broken_cisterns, open).
road(kensington_primary, east_chedwin_3_east, 0.135, paved, open).
road(east_chedwin_3_east, greater_portmore_primary_school, 0.109, paved, open).
road(belmont_park, belmont_park_primary, 0.163, paved, open).
road(belmont_park, west_aintree_7_west, 0.154, paved, open).
road(old_braeton, east_aintree, 0.025, paved, open).
road(old_braeton, calder_6_east, 0.092, paved, open).
road(west_aintree_7_west, epsom_8_west, 0.307, paved, open).
road(west_aintree_7_west, epsom_8_west, 0.146, paved, open).
road(belmont_park, greater_portmore, 0.148, paved, open).
road(east_aintree, ascot_high_school, 0.154, deep_potholes, open).
road(epsom_8_west, epsom_8_west, 0.059, deep_potholes, open).
road(east_aintree, east_queens_park, 0.088, paved, open).
road(east_aintree, belmont_park, 0.061, paved, open).
road(east_queens_park, belmont_park, 0.056, paved, open).
road(ascot_high_school, epsom_8_west, 0.149, paved, open).
road(ascot_high_school, west_aintree_7_west, 0.426, paved, open).
road(braeton_3_and_4, calder_6_east, 0.109, paved, open).
road(east_aintree, braeton_primary_and_junior_high, 0.05, paved, open).
road(sandown_park_3_north, sandown_park, 0.157, deep_potholes, open).
road(sandown_park_3_north, daytona, 0.096, paved, open).
road(daytona, caribbean_estates, 0.112, paved, open).
road(daytona, ascot_primary_school, 0.038, paved, closed).
road(ascot_primary_school, monza, 0.073, paved, open).
road(bridgeport, edgewater, 0.059, paved, open).
road(edgewater, bridgeview, 0.175, paved, open).
road(bridgeview, bridgeport, 0.074, paved, open).
road(bridgeport_primary, bridgeport_infant_sschool, 0.053, paved, open).
road(bridgeport_primary, westport, 0.202, paved, open).
road(westport, bridgeport_infant_sschool, 0.052, paved, open).
road(bridgeport_infant_sschool, bridgeport, 0.155, paved, open).
road(bridgeport, bridgeport_primary, 0.205, paved, open).
road(bridgeport, bridgeport_high_school, 0.146, paved, open).
road(bridgeport, bridgeport_basic_school, 0.177, paved, open).
road(bridgeport_high_school, bridgeport_basic_school, 0.07, paved, open).
road(westport, bridgeport_high_school, 0.104, paved, open).
road(westport, edgewater, 0.114, paved, open).
road(westport, portmore_missionary_preparatory_school, 0.239, paved, open).
road(bridgeport_high_school, portmore_missionary_preparatory_school, 0.061, broken_cisterns, open).
road(westport, bridgeport, 0.212, broken_cisterns, open).
road(bridgeport_police_station, bridgeport, 0.174, paved, open).
road(westmeade, westport, 0.156, paved, open).
road(westmeade, bridgeview, 0.022, paved, open).
road(westmead_willows, westmeade, 0.073, paved, open).
road(westmead_willows, garveymeade, 0.147, paved, open).
road(garveymeade, westmeade, 0.037, paved, open).
road(bridgeport_high_school, bridgeport_police_station, 0.225, paved, open).
road(bridgeport_police_station, bridgeport_primary, 0.171, broken_cisterns, open).
road(bridgeport_primary, port_henderson_primary_school, 0.213, paved, open).
road(bridgeport_police_station, port_henderson_primary_school, 0.052, paved, open).
road(portmore_missionary_preparatory_school, westbay, 0.07, paved, open).
road(westbay, bridgeport_high_school, 0.09, paved, open).
road(south_boro, the_naggo_head_primary_school, 0.15, paved, open).
road(south_boro, westport, 0.227, paved, open).
road(bridgeport_primary, south_boro, 0.058, paved, open).
road(the_naggo_head_primary_school, newland, 0.346, paved, open).
road(south_boro, newland, 0.275, paved, open).
road(newlands, portmore_pines, 0.085, paved, open).
road(braeton_1_and_2, marlin_avenue, 0.218, paved, open).
road(marine_park, mount_royal_estates, 0.03, paved, open).
road(monza, palms_of_portmore, 0.058, paved, open).
road(palms_of_portmore, braeton_primary_and_junior_high, 0.07, paved, open).
road(west_ascot, ascot_primary_school, 0.086, paved, open).
road(braeton_primary_and_junior_high, 100_man_police_station, 0.059, paved, open).
road(palms_of_portmore, 100_man_police_station, 0.058, paved, open).
road(west_ascot, monza, 0.086, paved, open).
road(monza, braeton_primary_and_junior_high, 0.088, paved, open).
road(portmore_country_club, 100_man_police_station, 0.056, paved, open).
road(west_ascot, east_aintree, 0.04, paved, open).
road(portmore_country_club, country_club_two, 0.565, paved, open).
road(portmore_country_club, palms_of_portmore, 0.136, deep_potholes, open).
road(braeton_primary_and_junior_high, west_ascot, 0.059, paved, closed).
road(palms_of_portmore, ascot_primary_school, 0.411, paved, open).
road(braeton_3_and_4, braeton_primary_and_junior_high, 0.156, broken_cisterns, open).
road(braeton_primary_and_junior_high, old_braeton, 0.038, paved, open).
road(braeton_3_and_4, neighbourhood_area, 0.286, paved, open).
road(braeton_3_and_4, marlin_avenue, 0.048, paved, open).
road(monza, caribbean_estates, 0.112, paved, open).
road(cumberland_meadows, rosemary_castle_newland, 0.084, paved, open).
road(passage_fort, rehoboth_basic, 0.167, paved, open).
road(sector_c_park, rosemary_castle_newland, 0.067, paved, open).
road(sector_c_park, west_cumberland, 0.031, paved, open).
road(cumberland_high, sector_c_park, 0.081, paved, open).
road(cumberland_high, cumberland_meadows, 0.056, paved, open).
road(westchester, cumberland_high, 0.072, paved, open).
road(south_borough_primary, cumberland_high, 0.047, deep_potholes, open).
road(cumberland, sector_c_park, 0.136, paved, open).
road(west_cumberland, cumberland, 0.091, deep_potholes, open).
road(independence_city, cumberland, 0.044, paved, closed).
road(independence_city, south_borough_primary, 0.153, paved, open).
road(rehoboth_basic, westchester, 0.067, paved, open).
road(cumberland_meadows, westmead_willows, 0.091, deep_potholes, open).
road(caymanas_gardens, cumberland, 0.049, paved, open).
road(caymanas_gardens, independence_city_primary_school, 0.145, paved, open).
road(caymanas_gardens, independence_city, 0.097, paved, open).
road(independence_city_primary_school, independence_city, 0.052, paved, open).
road(independence_city, rehoboth_basic, 0.051, paved, open).
road(cumberland, south_borough_primary, 0.07, paved, open).
road(portsmouth, portsmouth_basic, 0.04, paved, open).
road(portsmouth, portsmouth_primary, 0.071, paved, open).
road(waterford_high_school, portsmouth_primary, 0.044, deep_potholes, closed).
road(waterford_high, portsmouth_primary, 0.035, paved, open).
road(waterford_police_station, waterford_high_school, 0.069, paved, open).
road(passage_fort, waterford_fire_station, 0.117, paved, open).
road(waterford_fire_station, independence_city_primary_school, 0.041, paved, open).
road(waterford_primary_school, caymanas_gardens_b, 0.595, paved, open).
road(waterford_fire_station, waterford, 0.272, paved, open).
road(waterford_primary, waterford, 0.316, paved, open).
road(waterford_fire_station, waterford_police_station, 0.32, paved, open).
road(waterford_high, waterford, 0.314, paved, open).
road(independence_city, passage_fort, 0.374, paved, open).
road(waterford_fire_station, waterford_high_school, 0.038, paved, open).
road(waterford, waterford_high_school, 0.042, paved, open).
road(independence_city_primary_school, passage_fort, 0.041, paved, open).
road(waterford_primary, caymanas_gardens_b, 0.203, paved, open).
road(west_cumberland, cedar_manor, 0.045, paved, open).
road(cedar_manor, cumberland, 0.116, paved, open).
road(cedar_grove_academy, meadowvale, 0.15, paved, open).
road(meadowvale, caymanas_gardens, 0.524, paved, open).
road(christian_pen, hamilton_gardens, 0.119, paved, open).
road(christian_gardens, christian_gardens_basic_school, 0.117, paved, open).
road(christian_pen, christian_gardens, 0.241, paved, open).
road(hamilton_gardens, caymanas_gardens_b, 0.148, paved, open).
road(gregory_park, caymanas_gardens_b, 0.111, paved, open).
road(caymanas_gardens_b, gregory_park_primary_school, 0.116, paved, open).
road(gregory_park, christian_pen, 0.042, paved, open).
road(christian_gardens, cedar_grove, 0.058, paved, open).
road(washington_mews, newland, 0.035, paved, open).
road(washington_mews, newlands, 0.369, paved, open).
road(portmore_pines, newland, 0.374, paved, open).
road(newland, newlands, 0.352, paved, open).
road(garveymeade, cumberland_meadows, 0.197, paved, open).
road(garveymeade, newland_community_center, 1.011, deep_potholes, open).
road(mount_royal_estates, port_henderson_primary_school, 0.253, deep_potholes, open).
road(portmore_resilience_park_under_construction, portsmouth_basic, 0.799, deep_potholes, open).
road(westmead_willows, westport, 0.286, paved, open).
road(portmore_pines, rosemary_castle_newland, 0.096, paved, open).
road(cumberland_meadows, sector_c_park, 0.032, paved, open).
road(washington_mews, newland_community_center, 0.096, deep_potholes, open).
road(east_aintree, west_aintree_7_west, 0.049, paved, closed).
road(gore_tuca, kensington_primary, 0.076, paved, open).
road(greater_portmore_primary_school, east_sabina_2_east, 0.112, broken_cisterns, open).
road(west_kensington_4_west, kensington_primary, 0.14, paved, open).
road(daytona, sandown_park, 0.147, paved, open).
road(ascot_primary_school, caribbean_estates, 0.035, paved, closed).
road(christian_gardens_basic_school, christian_pen, 0.064, paved, open).
road(marlin_avenue, country_club_two, 0.561, paved, open).
road(west_queens_park_5_west, belmont_park, 0.119, paved, open).
road(cumberland_high, cumberland, 0.136, paved, open).
road(south_borough_primary, westchester, 0.098, paved, closed).
road(cedar_manor, portmore_pines, 1.906, paved, open).
road(greater_portmore_primary_school, west_chedwin_3_west, 0.314, paved, open).
road(east_chedwin_3_east, west_sabina_2_west, 0.162, deep_potholes, open).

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