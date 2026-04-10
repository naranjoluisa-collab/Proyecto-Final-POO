from django.urls import path, include
from rest_framework import routers
from api.views import PlataformaViewSet, JuegoViewSet, EquipoViewSet

router = routers.DefaultRouter()
router.register(r'plataformas', PlataformaViewSet)
router.register(r'juegos', JuegoViewSet)
router.register(r'equipos', EquipoViewSet)

urlpatterns = [
    path('', include(router.urls)),
]