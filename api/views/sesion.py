from rest_framework import viewsets
from api.models import Sesion
from api.serializers import SesionSerializer

class SesionViewSet(viewsets.ModelViewSet):
    queryset = Sesion.objects.all()
    serializer_class = SesionSerializer