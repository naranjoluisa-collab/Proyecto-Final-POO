from django.db import models
from .plataforma import Plataforma
from .juego_plataforma import JuegoPlataforma

class Juego(models.Model):
    nombre = models.CharField(max_length=100)
    calificacion_esrb = models.CharField(max_length=10)
    estudio_desarrollador = models.CharField(max_length=100)
    num_jugadores = models.IntegerField()
    tipo_juego = models.CharField(max_length=20)
    stock = models.IntegerField()

    plataformas = models.ManyToManyField(
        Plataforma,
        through=JuegoPlataforma,
        related_name='juegos'
    )

    class Meta:
        managed = False
        db_table = 'api_juego'

    def __str__(self):
        return self.nombre