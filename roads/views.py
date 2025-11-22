from django.shortcuts import render
from django.http import JsonResponse
import json
from roadnetwork import RoadNetworkSystem

# Initialize the Prolog system once
road_system = RoadNetworkSystem("roadNetwork.pl")


def index(request):
    """Main dashboard view"""
    return render(request, 'roads/index.html')


def find_path(request):
    """Find path between two locations"""
    if request.method == 'POST':
        try:
            data = json.loads(request.body)
            start = data.get('start', '').strip().lower().replace(" ", "_")
            end = data.get('end', '').strip().lower().replace(" ", "_")
            algorithm = data.get('algorithm', 'dijkstra')
            criteria = data.get('criteria', 'shortest_distance')
            
            if not start or not end:
                return JsonResponse({
                    'success': False,
                    'error': 'Start and end locations are required'
                })
            
            # Find path using Prolog
            path, distance = road_system.find_path(start, end, algorithm, criteria)
            
            if path and distance is not None:
                # Calculate travel time
                travel_time = road_system.calculate_travel_time(path)
                
                return JsonResponse({
                    'success': True,
                    'path': path,
                    'distance': distance,
                    'travel_time': travel_time,
                    'travel_time_minutes': travel_time * 60
                })
            else:
                return JsonResponse({
                    'success': False,
                    'error': 'No path found between these locations'
                })
                
        except Exception as e:
            return JsonResponse({
                'success': False,
                'error': str(e)
            })
    
    return render(request, 'roads/find_path.html')


def add_road(request):
    """Add a new road to the network"""
    if request.method == 'POST':
        try:
            data = json.loads(request.body)
            source = data.get('source', '').strip().lower().replace(" ", "_")
            dest = data.get('destination', '').strip().lower().replace(" ", "_")
            distance = float(data.get('distance', 0))
            road_type = data.get('road_type', 'paved')
            status = data.get('status', 'open')
            
            if not source or not dest or distance <= 0:
                return JsonResponse({
                    'success': False,
                    'error': 'Invalid input data'
                })
            
            success = road_system.add_road(source, dest, distance, road_type, status)
            
            return JsonResponse({
                'success': success,
                'message': f'Road added: {source} -> {dest}'
            })
            
        except Exception as e:
            return JsonResponse({
                'success': False,
                'error': str(e)
            })
    
    return render(request, 'roads/add_road.html')


def update_road_status(request):
    """Update road status"""
    if request.method == 'POST':
        try:
            data = json.loads(request.body)
            source = data.get('source', '').strip().lower().replace(" ", "_")
            dest = data.get('destination', '').strip().lower().replace(" ", "_")
            new_status = data.get('status', 'open')
            
            if not source or not dest:
                return JsonResponse({
                    'success': False,
                    'error': 'Source and destination are required'
                })
            
            success = road_system.update_road_status(source, dest, new_status)
            
            return JsonResponse({
                'success': success,
                'message': f'Road status updated: {source} -> {dest} is now {new_status}'
            })
            
        except Exception as e:
            return JsonResponse({
                'success': False,
                'error': str(e)
            })
    
    return render(request, 'roads/update_status.html')


def list_roads(request):
    """List all roads in the network"""
    try:
        # Query all roads from Prolog
        query_result = list(road_system.prolog.query("road(Source, Dest, Distance, Type, Status)"))
        
        roads = []
        for road in query_result:
            roads.append({
                'source': road['Source'],
                'destination': road['Dest'],
                'distance': road['Distance'],
                'type': road['Type'],
                'status': road['Status']
            })
        
        if request.headers.get('X-Requested-With') == 'XMLHttpRequest':
            return JsonResponse({'success': True, 'roads': roads})
        
        return render(request, 'roads/list_roads.html', {'roads': roads})
        
    except Exception as e:
        if request.headers.get('X-Requested-With') == 'XMLHttpRequest':
            return JsonResponse({'success': False, 'error': str(e)})
        return render(request, 'roads/list_roads.html', {'roads': [], 'error': str(e)})