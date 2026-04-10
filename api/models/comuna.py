from django.db import models

class Comuna(models.Model):
    nombre = models.CharField(max_length=45, unique=True)

    class Meta:
        managed = False
        db_table = 'api_comuna'

    def __str__(self):
        return self.nombre