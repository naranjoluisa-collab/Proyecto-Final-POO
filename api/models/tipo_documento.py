from django.db import models

class TipoDocumento(models.Model):
    nombre = models.CharField(max_length=45)

    class Meta:
        managed = False
        db_table = 'api_tipodocumento'