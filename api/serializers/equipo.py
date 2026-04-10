from rest_framework import serializers
from api.models.equipo import Equipo
from api.models.juego import Juego

class EquipoSerializer(serializers.ModelSerializer):
    # Esto permite que el frontend reciba el nombre del juego para mostrarlo en el select
    nombre_juego = serializers.ReadOnlyField(source='juego.nombre')

    class Meta:
        model = Equipo
        fields = [
            'id', 
            'nombre', 
            'juego', 
            'nombre_juego', 
            'horas_juego', 
            'nivel'
        ]

    def to_representation(self, instance):
        representation = super().to_representation(instance)
        # Asegura que horas_juego se envíe como número y no como string
        representation['horas_juego'] = float(instance.horas_juego)
        return representation