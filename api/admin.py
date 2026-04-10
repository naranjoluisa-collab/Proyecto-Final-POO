from django.contrib import admin
from api.models import (
    TipoDocumento, TipoUsuario, Plataforma, Juego,
    Trofeo, Usuario, Equipo, Consola, TipoControl, Control, Sesion
)

admin.site.register(TipoDocumento)
admin.site.register(TipoUsuario)
admin.site.register(Plataforma)
admin.site.register(Juego)
admin.site.register(Trofeo)
admin.site.register(Usuario)
admin.site.register(Equipo)
admin.site.register(Consola)
admin.site.register(TipoControl)
admin.site.register(Control)
admin.site.register(Sesion)