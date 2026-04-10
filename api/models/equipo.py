from django.db import models
from .juego import Juego
from .equipo_atleta import EquipoAtleta
from .equipo_trofeo import EquipoTrofeo

class Equipo(models.Model):
    nombre = models.CharField(max_length=100)
    juego = models.ForeignKey(Juego, on_delete=models.DO_NOTHING, db_column='juego_id')
    horas_juego = models.DecimalField(max_digits=8, decimal_places=2)
    nivel = models.IntegerField()

    atletas = models.ManyToManyField(
        'Usuario',
        through=EquipoAtleta,
        related_name='equipos'
    )

    trofeos = models.ManyToManyField(
        'Trofeo',
        through=EquipoTrofeo,
        related_name='equipos'
    )

    class Meta:
        managed = False
        db_table = 'api_equipo'

    def __str__(self):
        return self.nombre