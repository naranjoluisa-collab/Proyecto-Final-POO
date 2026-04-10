from django.db import models

class JuegoPlataforma(models.Model):
    juego = models.ForeignKey(
        'Juego', 
        on_delete=models.CASCADE, 
        db_column='juego_id'
    )
    plataforma = models.ForeignKey(
        'Plataforma', 
        on_delete=models.CASCADE, 
        db_column='plataforma_id'
    )
    class Meta:
        managed = False
        db_table = 'api_juego_plataformas'

    def __str__(self):
        return f"{self.juego.nombre} - {self.plataforma.nombre}"