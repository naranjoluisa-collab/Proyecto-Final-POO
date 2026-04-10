from rest_framework import viewsets
from api.models import Control, TipoControl
from api.serializers import ControlSerializer, TipoControlSerializer

class TipoControlViewSet(viewsets.ModelViewSet):
    queryset = TipoControl.objects.all()
    serializer_class = TipoControlSerializer

class ControlViewSet(viewsets.ModelViewSet):
    queryset = Control.objects.all()
    serializer_class = ControlSerializer