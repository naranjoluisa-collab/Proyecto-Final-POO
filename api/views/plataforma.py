from rest_framework import viewsets, permissions, status
from rest_framework.response import Response
from api.models.plataforma import Plataforma
from api.serializers.plataforma import PlataformaSerializer

class PlataformaViewSet(viewsets.ModelViewSet):
    queryset = Plataforma.objects.all()
    serializer_class = PlataformaSerializer

    def destroy(self, request, *args, **kwargs):
        # Si el usuario no es un administrador de Django, bloqueamos la acción
        if not request.user.is_superuser:
            return Response(
                {"detail": "La eliminación de plataformas solo está permitida desde el panel administrativo."},
                status=status.HTTP_403_FORBIDDEN
            )
        return super().destroy(request, *args, **kwargs)