from django.db import models
from .tipo_documento import TipoDocumento
from .tipo_usuario import TipoUsuario
from .barrio import Barrio

class Usuario(models.Model):
    tipo_documento = models.ForeignKey(TipoDocumento, on_delete=models.DO_NOTHING, db_column='tipo_documento_id')
    num_documento = models.CharField(max_length=20, unique=True)
    nombre_completo = models.CharField(max_length=100)
    edad = models.IntegerField(null=True, blank=True)
    sexo = models.CharField(max_length=15, null=True, blank=True)
    barrio = models.ForeignKey(Barrio, on_delete=models.DO_NOTHING, db_column='barrio_id')
    direccion = models.CharField(max_length=100, null=True, blank=True)
    nickname = models.CharField(max_length=45, unique=True)
    contrasena = models.CharField(max_length=255)
    tipo_usuario = models.ForeignKey(TipoUsuario, on_delete=models.DO_NOTHING, db_column='tipo_usuario_id')
    puntos_totales = models.IntegerField(default=0)
    acudiente = models.ForeignKey('self', on_delete=models.DO_NOTHING, db_column='acudiente_id', null=True, blank=True)

    class Meta:
        managed = False
        db_table = 'api_usuario'

    def asignar_trofeo(self, trofeo):
        if self.trofeos.filter(id=trofeo.id).exists():
            raise ValueError(f"El usuario ya posee el trofeo '{trofeo.nombre}'.")
        self.trofeos.add(trofeo)
        self.puntos_totales += trofeo.puntos
        self.save()