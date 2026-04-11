from rest_framework import serializers
from api.models.equipo import Equipo
from api.models.juego import Juego

class EquipoSerializer(serializers.ModelSerializer):
    # Permite que el frontend reciba el nombre del juego para mostrarlo en el select
    nombre_juego = serializers.ReadOnlyField(source='juego.nombre')
    
    # Campo calculado para determinar el rango basado en horas de juego
    nivel_texto = serializers.SerializerMethodField()

    class Meta:
        model = Equipo
        fields = [
            'id', 
            'nombre', 
            'juego', 
            'nombre_juego', 
            'horas_juego', 
            'nivel',
            'nivel_texto' # Nuevo campo para el frontend
        ]

    def get_nivel_texto(self, obj):
        """
        Lógica de rangos para el Centro de Entrenamiento E-Sports
        """
        horas = float(obj.horas_juego)
        if horas >= 100:
            return "Súper Experto"
        elif horas >= 50:
            return "Experto"
        elif horas >= 10:
            return "Avanzado"
        else:
            return "Amateur"

    def to_representation(self, instance):
        representation = super().to_representation(instance)
        representation['horas_juego'] = float(instance.horas_juego)
        return representation