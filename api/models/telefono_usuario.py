from django.db import models
from .usuario import Usuario
from .tipo_contacto import TipoContacto

class TelefonoUsuario(models.Model):
    usuario = models.ForeignKey(Usuario, on_delete=models.CASCADE, db_column='usuario_id')
    numero = models.CharField(max_length=20)
    tipo = models.ForeignKey(TipoContacto, on_delete=models.DO_NOTHING, db_column='tipo_id')

    class Meta:
        managed = False
        db_table = 'api_telefonousuario'