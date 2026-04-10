from rest_framework import serializers
from api.models import Sesion

class SesionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Sesion
        fields = '__all__'