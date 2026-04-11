from django.db import models
from .juego import Juego
from .equipo_atleta import EquipoAtleta
from .equipo_trofeo import EquipoTrofeo

class Equipo(models.Model):
    nombre = models.CharField(max_length=100)
    juego = models.ForeignKey(Juego, on_delete=models.DO_NOTHING, db_column='juego_id')
    horas_juego = models.DecimalField(max_digits=8, decimal_places=2)
    nivel = models.CharField(max_length=20, default='AMATEUR')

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
    
    def calcular_nivel(self):
        horas = float(self.horas_juego)
        if horas >= 500:
            nuevo_nivel = 'SÚPER EXPERTO'
        elif horas >= 300:
            nuevo_nivel = 'EXPERTO'
        elif horas >= 150:
            nuevo_nivel = 'AVANZADO'
        else:
            nuevo_nivel = 'AMATEUR'
        self.nivel = nuevo_nivel
        self.save()
        return nuevo_nivel

    def asignar_atleta(self, usuario):
        if self.atletas.filter(id=usuario.id).exists():
            raise ValueError(f"El usuario {usuario.nickname} ya es atleta de este equipo.")
        self.atletas.add(usuario)