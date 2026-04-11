from django.db import models
from .plataforma import Plataforma

class Consola(models.Model):
    num_serie       = models.CharField(max_length=45, unique=True)
    nombre          = models.CharField(max_length=100)
    stock           = models.IntegerField(default=0)
    direccion_ip    = models.CharField(max_length=45)
    mac_utp         = models.CharField(max_length=45)
    mac_wifi        = models.CharField(max_length=45)
    total_controles = models.IntegerField(default=0)
    plataforma      = models.ForeignKey(Plataforma, on_delete=models.PROTECT)

    class Meta:
        db_table = 'Consola'

    def __str__(self):
        return self.nombre
    
    def registrar_entrada(self):
        self.stock += 1
        self.save()

    def registrar_salida(self):
        if self.stock <= 0:
            raise ValueError(f"Sin stock disponible para la consola '{self.nombre}'.")
        self.stock -= 1
        self.save()