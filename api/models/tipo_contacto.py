from django.db import models

class TipoContacto(models.Model):
    nombre = models.CharField(max_length=45)

    class Meta:
        managed = False
        db_table = 'api_tipocontacto'

    def __str__(self):
        return self.nombre