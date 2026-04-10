from rest_framework import serializers
from api.models import Control, TipoControl

class TipoControlSerializer(serializers.ModelSerializer):
    class Meta:
        model = TipoControl
        fields = '__all__'

class ControlSerializer(serializers.ModelSerializer):
    class Meta:
        model = Control
        fields = '__all__'