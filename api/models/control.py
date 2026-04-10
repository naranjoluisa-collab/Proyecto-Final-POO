from django.db import models
from .plataforma import Plataforma

class TipoControl(models.Model):
    nombre = models.CharField(max_length=45)

    class Meta:
        db_table = 'Tipo_Control'

    def __str__(self):
        return self.nombre


class Control(models.Model):
    num_serie    = models.CharField(max_length=45, unique=True)
    tipo_control = models.ForeignKey(TipoControl, on_delete=models.PROTECT)
    plataforma   = models.ForeignKey(Plataforma, on_delete=models.PROTECT)

    class Meta:
        db_table = 'Control'

    def __str__(self):
        return self.num_serie