from django.db import models

class Plataforma(models.Model):
    nombre = models.CharField(max_length=45)
    descripcion = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'api_plataforma'