from django.db import models
from api.models.juego import Juego
from api.models.usuario import Usuario

class Sesion(models.Model):
    ESTADOS = [
        ('AGENDADA', 'Agendada'),
        ('EN_CURSO', 'En Curso'),
        ('FINALIZADA', 'Finalizada'),
        ('CANCELADA', 'Cancelada'),
    ]

    juego = models.ForeignKey(Juego, on_delete=models.SET_NULL, null=True, blank=True, related_name='sesiones')
    arbitro = models.ForeignKey(Usuario, on_delete=models.SET_NULL, null=True, blank=True, related_name='sesiones_arbitradas')
    fecha_agendamiento = models.DateField()
    hora_inicio = models.TimeField(null=True, blank=True)
    hora_fin = models.TimeField(null=True, blank=True)
    puntos_experiencia = models.IntegerField(default=0)
    estado = models.CharField(max_length=20, choices=ESTADOS, default='AGENDADA')

    class Meta:
        db_table = 'sesion_entrenamiento'

    def __str__(self):
        return f"Sesion {self.id} - {self.fecha_agendamiento} [{self.estado}]"

    def iniciar_sesion(self):
        if self.estado != 'AGENDADA':
            raise ValueError(f"No se puede iniciar una sesión en estado '{self.estado}'.")
        from django.utils import timezone
        self.estado = 'EN_CURSO'
        self.hora_inicio = timezone.now().time()
        self.save()

    def cerrar_sesion(self):
        if self.estado != 'EN_CURSO':
            raise ValueError(f"No se puede cerrar una sesión en estado '{self.estado}'.")
        from django.utils import timezone
        self.estado = 'FINALIZADA'
        self.hora_fin = timezone.now().time()
        self.puntos_experiencia = 10
        self.save()

    def cancelar_sesion(self, motivo=''):
        if self.estado not in ('AGENDADA', 'EN_CURSO'):
            raise ValueError(f"No se puede cancelar una sesión en estado '{self.estado}'.")
        self.estado = 'CANCELADA'
        self.puntos_experiencia = 0
        self.save()