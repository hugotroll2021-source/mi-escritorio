# Mi escritorio para CachyOS

Hyprland + Serpantinum (barra, lanzador, widgets, bloqueo…), con los colores sacados del fondo.

## Instalar
```
curl -fsSL https://raw.githubusercontent.com/hugotroll2021-source/mi-escritorio/main/instalar.sh | bash
```
Sin `sudo` delante: ya pide la contraseña cuando hace falta. Primero actualiza el sistema entero.
Después cierra sesión y elige **Hyprland (uwsm-managed)**. Tu escritorio actual sigue disponible en esa misma lista.

## Volver atrás
Tu configuración anterior queda en `~/copia-antes-del-escritorio-FECHA`. Ejecuta el `restaurar.sh` de dentro.

## Atajos (SUPER = tecla Windows)
| Tecla | Qué hace |
|---|---|
| SUPER | Lanzador de aplicaciones |
| SUPER + Q / Intro | Terminal |
| SUPER + C | Cerrar ventana |
| SUPER + E / F | Archivos / Firefox |
| SUPER + W | Cambiar fondo (y con él los colores) |
| SUPER + H | Ajustes |
| SUPER + A | Pantalla completa |
| SUPER + D | Ventana flotante |
| SUPER + X | Portapapeles |
| SUPER + N / V / B / S / M | Red / volumen / sistema / calendario / música |
| SUPER + L | Bloquear |
| SUPER + 1…5 (+ SHIFT) | Ir al espacio (mover la ventana) |
| Impr Pant (+ SHIFT) | Captura (y editar) |

## Lo que quizá quieras tocar
- **Monitores**: `~/.config/hypr/config/monitors.lua` (por defecto, la mayor resolución y escala automática).
- **Teclado**: `kb_layout` en `~/.config/hypr/config/settings.lua` (viene en español).
- **NVIDIA**: líneas comentadas al final de `~/.config/uwsm/env`.
- **El tiempo**: pon tu ciudad en los ajustes (SUPER + H).
- **Actualizar Serpantinum** (https://github.com/ilyamiro/serpantinum) puede pisar los retoques de este paquete.

## Créditos
Serpantinum es de ilyamiro (AGPL-3.0, código en su repositorio); aquí va con pequeños retoques. Plugin split-monitor-workspaces de zjeffer.
