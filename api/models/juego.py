from django.db import models
from .plataforma import Plataforma
from .juego_plataforma import JuegoPlataforma

class Juego(models.Model):
    nombre = models.CharField(max_length=100)
    calificacion_esrb = models.CharField(max_length=10)
    estudio_desarrollador = models.CharField(max_length=100)
    num_jugadores = models.IntegerField()
    tipo_juego = models.CharField(max_length=20)
    stock = models.IntegerField()

    plataformas = models.ManyToManyField(
        Plataforma,
        through=JuegoPlataforma,
        related_name='juegos'
    )

    class Meta:
        managed = False
        db_table = 'api_juego'

    def __str__(self):
        return self.nombre
    
    def registrar_existencia(self, cantidad):
        """Registra entrada o salida de stock. Positivo = entrada, Negativo = salida."""
        if not isinstance(cantidad, int):
            raise TypeError("La cantidad debe ser un número entero.")
        nuevo_stock = self.stock + cantidad
        if nuevo_stock < 0:
            raise ValueError(f"Stock insuficiente. Actual: {self.stock}, solicitado: {abs(cantidad)}.")
        self.stock = nuevo_stock
        self.save()