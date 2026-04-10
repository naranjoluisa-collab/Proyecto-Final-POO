from django.db import models

class EquipoTrofeo(models.Model):
    equipo = models.ForeignKey('Equipo', on_delete=models.CASCADE, db_column='equipo_id')
    trofeo = models.ForeignKey('Trofeo', on_delete=models.CASCADE, db_column='trofeo_id')

    class Meta:
        managed = False
        db_table = 'api_equipo_trofeos'