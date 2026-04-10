from django.db import models
from .juego import Juego

class Trofeo(models.Model):
    nombre = models.CharField(max_length=100)
    puntos = models.IntegerField(default=0)
    juego = models.ForeignKey(Juego, on_delete=models.CASCADE, db_column='juego_id')

    class Meta:
        managed = False
        db_table = 'api_trofeo'