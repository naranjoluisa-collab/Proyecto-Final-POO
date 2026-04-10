from django.db import models
from .comuna import Comuna

class Barrio(models.Model):
    nombre = models.CharField(max_length=45)
    comuna = models.ForeignKey(Comuna, on_delete=models.DO_NOTHING, db_column='comuna_id')

    class Meta:
        managed = False
        db_table = 'api_barrio'

    def __str__(self):
        return self.nombre