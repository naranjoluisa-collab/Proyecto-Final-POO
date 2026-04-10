from django.db import models
from .juego import Juego
from .usuario import Usuario
from .equipo import Equipo


class Sesion(models.Model):
    fecha_agendamiento = models.DateField()
    hora_inicio = models.TimeField()
    hora_fin = models.TimeField()
    estado = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'sesion_entrenamiento'




class SesionParticipante(models.Model):
    id_sesion = models.ForeignKey(
        'Sesion',
        on_delete=models.DO_NOTHING,
        db_column='id_Sesion'
    )
    id_usuario = models.ForeignKey(
        'Usuario',
        on_delete=models.DO_NOTHING,
        db_column='id_Usuario',
        null=True,
        blank=True
    )
    id_equipo = models.ForeignKey(
        'Equipo',
        on_delete=models.DO_NOTHING,
        db_column='id_Equipo',
        null=True,
        blank=True
    )

    class Meta:
        managed = False
        db_table = 'Sesion_Participante'