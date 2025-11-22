"""
Rural Road Network Path-Finding System
Python Interface for Prolog Backend
"""

from pyswip import Prolog
import sys

class RoadNetworkSystem:
    def __init__(self, prolog_file="roadNetwork.pl"):
        """Initialize the Prolog engine and load the road network"""
        try:
            self.prolog = Prolog()
            self.prolog.consult(prolog_file)
            print(f"✓ Successfully loaded {prolog_file}")
        except Exception as e:
            print(f"✗ Error loading Prolog file: {e}")
            sys.exit(1)
    
    def find_path(self, start, end, algorithm="dijkstra", criteria="shortest_distance"):
        """Find path between two locations using specified algorithm and criteria"""
        try:
            # Query Prolog (no quotes needed for lowercase atoms)
            query = f"find_path({start}, {end}, {algorithm}, {criteria}, Path, Distance)"
            results = list(self.prolog.query(query))
            
            if results:
                result = results[0]
                path = result['Path']
                distance = result['Distance']
                return path, distance
            else:
                return None, None
        except Exception as e:
            print(f"Error finding path: {e}")
            return None, None
    
    def calculate_travel_time(self, path):
        """Calculate total travel time for a path"""
        try:
            path_str = str(path).replace("'", "")
            query = f"calculate_travel_time({path_str}, Time)"
            results = list(self.prolog.query(query))
            if results:
                return results[0]['Time']
            return 0
        except Exception as e:
            print(f"Error calculating time: {e}")
            return 0
    
    def add_road(self, source, dest, distance, road_type, status):
        """Add a new road to the network"""
        try:
            query = f"add_road({source}, {dest}, {distance}, {road_type}, {status})"
            list(self.prolog.query(query))
            print(f"✓ Road added: {source} -> {dest}")
            return True
        except Exception as e:
            print(f"✗ Error adding road: {e}")
            return False
    
    def update_road_status(self, source, dest, new_status):
        """Update the status of an existing road"""
        try:
            query = f"update_road_status({source}, {dest}, {new_status})"
            list(self.prolog.query(query))
            print(f"✓ Road status updated: {source} -> {dest} is now {new_status}")
            return True
        except Exception as e:
            print(f"✗ Error updating road: {e}")
            return False
    
    def list_all_roads(self):
        """Display all roads in the network"""
        try:
            print("\n" + "="*60)
            print("CURRENT ROAD NETWORK")
            print("="*60)
            list(self.prolog.query("list_all_roads"))
            print("="*60 + "\n")
        except Exception as e:
            print(f"Error listing roads: {e}")


def display_menu():
    """Display main menu"""
    print("\n" + "="*60)
    print("   RURAL ROAD NETWORK PATH-FINDING SYSTEM")
    print("="*60)
    print("1. Find Path")
    print("2. Admin: Add Road")
    print("3. Admin: Update Road Status")
    print("4. Admin: View All Roads")
    print("5. Exit")
    print("="*60)


def get_algorithm_choice():
    """Get algorithm selection from user"""
    print("\nSelect Algorithm:")
    print("1. Dijkstra (Shortest Distance)")
    print("2. BFS (Breadth-First Search)")
    print("3. DFS (Depth-First Search)")
    print("4. A* (A-Star with Heuristic)")
    
    choice = input("Choice (1-4): ").strip()
    algorithms = {
        '1': 'dijkstra',
        '2': 'bfs',
        '3': 'dfs',
        '4': 'astar'
    }
    return algorithms.get(choice, 'dijkstra')


def get_criteria_choice():
    """Get path criteria from user"""
    print("\nSelect Path Criteria:")
    print("1. Shortest Distance")
    print("2. Avoid Unpaved Roads")
    print("3. Avoid Closed Roads")
    print("4. Avoid Broken Cisterns")
    print("5. Avoid Deep Potholes")
    print("6. Paved Roads Only")
    
    choice = input("Choice (1-6): ").strip()
    criteria = {
        '1': 'shortest_distance',
        '2': 'avoid_unpaved',
        '3': 'avoid_closed',
        '4': 'avoid_cisterns',
        '5': 'avoid_potholes',
        '6': 'paved_only'
    }
    return criteria.get(choice, 'shortest_distance')


def display_path_result(path, distance, travel_time, start, end):
    """Display the path finding results"""
    print("\n" + "="*60)
    print("PATH FOUND!")
    print("="*60)
    print(f"From: {start.upper()}")
    print(f"To: {end.upper()}")
    print("-"*60)
    print("Route:")
    for i, location in enumerate(path, 1):
        if i < len(path):
            print(f"  {i}. {location} →")
        else:
            print(f"  {i}. {location} (DESTINATION)")
    print("-"*60)
    print(f"Total Distance: {distance:.2f} km")
    print(f"Estimated Travel Time: {travel_time:.2f} hours ({travel_time*60:.0f} minutes)")
    print("="*60 + "\n")


def find_path_interface(system):
    """Interface for finding paths"""
    print("\n--- FIND PATH ---")
    
    # Get locations
    start = input("Enter starting location: ").strip().lower().replace(" ", "_")
    end = input("Enter destination: ").strip().lower().replace(" ", "_")
    
    if not start or not end:
        print("✗ Invalid input. Please try again.")
        return
    
    # Get algorithm and criteria
    algorithm = get_algorithm_choice()
    criteria = get_criteria_choice()
    
    print(f"\nSearching for path using {algorithm.upper()} with criteria: {criteria}...")
    
    # Find path
    path, distance = system.find_path(start, end, algorithm, criteria)
    
    if path and distance is not None:
        # Calculate travel time
        travel_time = system.calculate_travel_time(path)
        display_path_result(path, distance, travel_time, start, end)
    else:
        print("\n" + "="*60)
        print("✗ NO PATH FOUND")
        print("="*60)
        print(f"No available route from {start} to {end}")
        print("Possible reasons:")
        print("  • Road is closed")
        print("  • No connecting roads")
        print("  • Criteria too restrictive")
        print("="*60 + "\n")


def add_road_interface(system):
    """Interface for adding roads"""
    print("\n--- ADD NEW ROAD ---")
    
    source = input("Source location: ").strip().lower().replace(" ", "_")
    dest = input("Destination location: ").strip().lower().replace(" ", "_")
    
    try:
        distance = float(input("Distance (km): ").strip())
    except ValueError:
        print("✗ Invalid distance. Please enter a number.")
        return
    
    print("\nRoad Type:")
    print("1. Paved")
    print("2. Unpaved")
    print("3. Broken Cisterns")
    print("4. Deep Potholes")
    type_choice = input("Choice (1-4): ").strip()
    
    road_types = {
        '1': 'paved',
        '2': 'unpaved',
        '3': 'broken_cisterns',
        '4': 'deep_potholes'
    }
    road_type = road_types.get(type_choice, 'paved')
    
    status = input("Status (open/closed): ").strip().lower()
    if status not in ['open', 'closed']:
        status = 'open'
    
    system.add_road(source, dest, distance, road_type, status)


def update_road_interface(system):
    """Interface for updating road status"""
    print("\n--- UPDATE ROAD STATUS ---")
    
    source = input("Source location: ").strip().lower().replace(" ", "_")
    dest = input("Destination location: ").strip().lower().replace(" ", "_")
    new_status = input("New status (open/closed): ").strip().lower()
    
    if new_status not in ['open', 'closed']:
        print("✗ Invalid status. Must be 'open' or 'closed'.")
        return
    
    system.update_road_status(source, dest, new_status)


def main():
    """Main program loop"""
    print("\nInitializing Rural Road Network System...")
    
    # Initialize system
    system = RoadNetworkSystem("roadNetwork.pl")
    
    while True:
        display_menu()
        choice = input("Select option (1-5): ").strip()
        
        if choice == '1':
            find_path_interface(system)
        elif choice == '2':
            add_road_interface(system)
        elif choice == '3':
            update_road_interface(system)
        elif choice == '4':
            system.list_all_roads()
        elif choice == '5':
            print("\nThank you for using the Rural Road Network System!")
            print("Goodbye!\n")
            break
        else:
            print("✗ Invalid choice. Please select 1-5.")
        
        input("\nPress Enter to continue...")


if __name__ == "__main__":
    main()