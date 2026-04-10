from django.db import models

class EquipoAtleta(models.Model):
    equipo = models.ForeignKey('Equipo', on_delete=models.CASCADE, db_column='equipo_id')
    usuario = models.ForeignKey('Usuario', on_delete=models.CASCADE, db_column='usuario_id')

    class Meta:
        managed = False
        db_table = 'api_equipo_atletas'