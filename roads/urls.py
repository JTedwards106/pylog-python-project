from django.urls import path
from . import views

app_name = 'roads'

urlpatterns = [
    path('', views.index, name='index'),
    path('find-path/', views.find_path, name='find_path'),
    path('add-road/', views.add_road, name='add_road'),
    path('update-status/', views.update_road_status, name='update_status'),
    path('list-roads/', views.list_roads, name='list_roads'),
]