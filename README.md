<h1 align="center">Hokuto no Ken para R36S y R36S Max</h1>
<p align="center"><strong>Shinpan no Sōsōsei Kengō Retsuden</strong><br>PortsDani · PlayStation 2 · NTSC-J · Linux ARM64 · 4:3</p>
<p align="center"><img src="portada.jpg" width="380" alt="Hokuto no Ken · Carátula japonesa de PlayStation 2"></p>
<p align="center">
<a href="https://github.com/Riosporteador124/hokuto-no-ken-r36s/releases/download/2026-12-29/hokuto-no-ken-r36s.zip"><img src="https://img.shields.io/badge/Descargar_port-ZIP-c81f35?style=for-the-badge" alt="Descargar port ZIP"></a>
<a href="https://riosporteador124.github.io/ports-by-dani/#ports"><img src="https://img.shields.io/badge/Ports_by_Dani-Cat%C3%A1logo-24292f?style=for-the-badge" alt="Ports by Dani · Catálogo"></a>
</p>
<p align="center"><a href="#gameplay">Gameplay</a> · <a href="#instalación">Instalación</a> · <a href="#controles">Controles</a> · <a href="#rendimiento">Rendimiento</a> · <a href="#solución-de-problemas">Ayuda</a> · <a href="https://github.com/Riosporteador124/hokuto-no-ken-r36s/releases/tag/2026-12-29">Ver release</a></p>

**Port de la edición japonesa de PS2 para portátiles Linux ARM64.** Necesitas tu propia ISO **SLPM-66660**. PortsDani registró **59,75 FPS de media en combate** en R36S Max.

Descarga [hokuto-no-ken-r36s.zip](https://github.com/Riosporteador124/hokuto-no-ken-r36s/releases/download/2026-12-29/hokuto-no-ken-r36s.zip) para jugar. El ZIP de código de GitHub contiene los scripts, los avisos de licencia y la [guía en texto](Guia.txt). El ejecutable ARM64 y las bibliotecas se distribuyen en la descarga del port.

El port permite jugar directamente desde tu ISO de PS2 o preparar una copia compacta que ocupa **520,23 MiB**. Conserva los gráficos y el sonido del disco original. El ZIP del port incluye el lanzador, el ejecutable ARM64, el preparador de Windows y las bibliotecas de compatibilidad. Cada jugador aporta su propia imagen del juego.

## Gameplay

**Kenshiro contra Heart** · Cinco fotogramas consecutivos del combate en modo Arcade. Pulsa cualquier captura para abrir el PNG original.

<p align="center">
  <a href="capturas/kenshiro-heart-2968.png"><img src="capturas/kenshiro-heart-2968.png" width="70%" alt="Kenshiro contra Heart, fotograma 2968"></a>
</p>

<p align="center">
  <a href="capturas/kenshiro-heart-2969.png"><img src="capturas/kenshiro-heart-2969.png" width="48%" alt="Kenshiro contra Heart, fotograma 2969"></a>
  <a href="capturas/kenshiro-heart-2970.png"><img src="capturas/kenshiro-heart-2970.png" width="48%" alt="Kenshiro contra Heart, fotograma 2970"></a>
</p>

<p align="center">
  <a href="capturas/kenshiro-heart-2971.png"><img src="capturas/kenshiro-heart-2971.png" width="48%" alt="Kenshiro contra Heart, fotograma 2971"></a>
  <a href="capturas/kenshiro-heart-2972.png"><img src="capturas/kenshiro-heart-2972.png" width="48%" alt="Kenshiro contra Heart, fotograma 2972"></a>
</p>

## Ficha del port

| Característica | Detalle |
| --- | --- |
| Juego | Hokuto no Ken · Shinpan no Sōsōsei Kengō Retsuden |
| Género | Lucha en 2D |
| Plataforma original | PlayStation 2 |
| Edición requerida | Japón, NTSC-J, versión 1.00 |
| Código de disco | SLPM-66660 |
| Ejecutable de la ISO | `SLPM_666.60` |
| Idioma | Edición japonesa original, sin parche de traducción incluido |
| Sistema de destino | Linux ARM64 (`aarch64`) |
| Vídeo | SDL2 y OpenGL ES 3, superficie de 640 × 480, presentación 4:3 |
| Audio | Estéreo a 48 kHz, con soporte para ALSA |
| Port | `hokuto-no-ken-r36s.zip` · 10,57 MiB |
| Datos admitidos | Una ISO compatible o el paquete compacto generado por el preparador |
| Partida | `hokutonoken/state/hokuto.ps2` |
| Registro | `hokutonoken/logs/ports.log` |

**El port se distribuye sin la ISO, sin los datos compactos del juego y sin una BIOS de PS2.** Incluye una plantilla vacía para crear la tarjeta de memoria virtual en el primer inicio.

## Compatibilidad

Las pruebas de juego realizadas en **ArkOSClone, dArkOSClone, dArkOS RE, dArkOS EN y DavOS** dieron buen resultado y se observaron combates a 60 FPS. La medición detallada que se conserva corresponde a una R36S Max con dArkOS4Clone. La cifra exacta puede variar según la consola, el controlador gráfico y la escena.

El port necesita un sistema capaz de ejecutar aplicaciones ARM64. El lanzador usa PortCompat para localizar la instalación, aplicar el perfil de mando y elegir las bibliotecas compatibles. Conserva el controlador gráfico del firmware.

### Qué necesitas

- El archivo `hokuto-no-ken-r36s.zip` extraído.
- Tu ISO japonesa de **4.610.785.280 bytes**. El nombre puede variar. La edición y el contenido deben coincidir.
- Para jugar directamente con la ISO, una tarjeta que admita archivos de más de 4 GiB, como exFAT.
- Para la preparación compacta en Windows, Python 3.9 o posterior. Una vez preparado el juego, la consola puede ejecutarlo sin Python.

La imagen requerida contiene `BOOT2 = cdrom0:\SLPM_666.60;1` en `SYSTEM.CNF`. Si tienes dudas sobre la edición, usa la comprobación SHA-256 del final de la guía antes de copiarla.

## Instalación

Elige **una** de las siguientes opciones. Ambas utilizan el mismo ejecutable y la misma carpeta de guardado.

| Método | Datos que van en `gamedata` | Espacio recomendado en la tarjeta |
| --- | --- | --- |
| Compacto, preparado en PC | `hokuto.p2d` y `hokuto.p2d.sha256` | 600 MiB libres |
| ISO directa, sin preparación en PC | Una sola imagen `.iso` | 4,5 GiB libres |

Las recomendaciones dejan margen para el port y la tarjeta de memoria virtual. Si guardas el ZIP y los archivos extraídos en el mismo dispositivo, reserva espacio adicional.

### Opción A · Preparación compacta en Windows

Es la opción recomendada para ahorrar espacio y para tarjetas FAT32. La ISO original supera el límite de tamaño de un archivo en FAT32.

1. Extrae el ZIP del port en una carpeta del PC.
2. Abre `Preparar Hokuto no Ken en PC.cmd` y selecciona tu ISO. También puedes arrastrar la ISO encima del archivo `.cmd`.
3. Espera a que finalicen la conversión y la verificación. El preparador deja los dos archivos necesarios en `hokutonoken/gamedata/`.
4. Copia `Hokuto no Ken.sh` y la carpeta completa `hokutonoken` a la carpeta `ports` de la tarjeta.
5. Conserva la ISO original en el PC. En la tarjeta solo necesitas el archivo compacto y su archivo de verificación.
6. Expulsa la tarjeta de forma segura, abre **Ports** e inicia **Hokuto no Ken**.

Si prefieres preparar los datos desde una terminal, abre la carpeta donde extrajiste el port y ejecuta el siguiente comando en Windows. Ajusta la ruta a tu ISO.

```powershell
py -3 ".\hokutonoken\preparar_pc.py" "C:\Juegos\Hokuto SnSKR.iso"
```

El preparador conserva la imagen original. Si ya existe `hokuto.p2d` en el destino, se detiene para evitar sobrescribirlo. Si necesitas repetir la conversión, mueve la pareja anterior a otra carpeta.

### Opción B · ISO directa en la consola

1. Extrae `Hokuto no Ken.sh` y la carpeta `hokutonoken` en `ports`.
2. Coloca una única ISO compatible en `ports/hokutonoken/gamedata/`.
3. Abre **Hokuto no Ken** desde Ports. La consola verifica la imagen y la utiliza directamente.
4. Deja la ISO en esa carpeta. El port seguirá leyéndola durante la partida.

Este método permite jugar sin utilizar el preparador de Windows. La consola no convierte la ISO a P2D automáticamente. Para pasar después al formato compacto, retira la ISO de `gamedata` una vez que tengas los dos archivos preparados. Si encuentra una ISO, el lanzador le da prioridad.

### Estructura de la instalación compacta

```text
ports/
├── Hokuto no Ken.sh
└── hokutonoken/
    ├── hokuto
    ├── VERSION REQUERIDA.txt
    ├── preparar_pc.py
    ├── compat/
    │   ├── portcompat.sh
    │   ├── portlibs.sh
    │   ├── portlibs/
    │   └── blank.ps2.gz
    ├── gamedata/
    │   ├── hokuto.p2d
    │   └── hokuto.p2d.sha256
    ├── state/
    │   ├── hokuto.ps2
    │   └── disc.ok
    └── logs/
        └── ports.log
```

El árbol muestra los archivos principales. En la instalación directa, la ISO ocupa el lugar de los dos archivos P2D. El port crea `state` y `logs` al iniciarse.

### Primer inicio

El lanzador lee los datos y comprueba su huella SHA-256. La primera apertura puede tardar más, sobre todo si utilizas la ISO de 4,29 GiB. Espera a que termine antes de cerrar el juego o retirar la tarjeta.

Tras una comprobación correcta, el lanzador escribe `state/disc.ok`. Las siguientes aperturas reutilizan ese resultado mientras coincidan la huella esperada, el tamaño y las marcas de tiempo del archivo. Si cambias los datos, el port vuelve a verificarlos.

## Controles

| Control | Función |
| --- | --- |
| Cruceta o stick izquierdo | Desplazarse por los menús y mover al personaje |
| Botón frontal superior | Triángulo de PS2 |
| Botón frontal derecho | Círculo de PS2 |
| Botón frontal inferior | Cruz de PS2 |
| Botón frontal izquierdo | Cuadrado de PS2 |
| Botones superiores | L1 y R1 |
| Gatillos | L2 y R2 |
| Start | Iniciar o pausar según la pantalla |
| R3, pulsación del stick derecho | Mostrar u ocultar los FPS |
| Select + Start | Salir del juego y regresar a Ports |

Las posiciones corresponden al mapeo estándar de SDL2. Las letras impresas pueden cambiar entre consolas. Si un menú japonés no responde al botón inferior, prueba con **Círculo**, el botón frontal derecho.

El contador empieza oculto en cada apertura. Pulsa **R3** durante una pelea para consultarlo. Se actualiza aproximadamente una vez por segundo.

## Guardado y actualizaciones

La partida se guarda en **`hokutonoken/state/hokuto.ps2`**, la tarjeta de memoria virtual de PS2. El lanzador crea una tarjeta vacía cuando falta ese archivo y conserva la existente al abrir el juego.

1. Guarda desde el juego y espera a que termine la escritura antes de salir.
2. Para actualizar, conserva las carpetas **`state` y `gamedata`**.
3. Sustituye el lanzador, el ejecutable, las bibliotecas y los archivos del port por los de la nueva versión.
4. Para pasar de ISO a P2D, cambia únicamente los archivos del disco en `gamedata`. El progreso sigue en `state`.

Si quieres trasladar tu partida a otra tarjeta, copia `state` con el juego cerrado. Si ya hay otra partida en el destino, guárdala aparte antes de reemplazarla. El archivo `disc.ok` solo registra la verificación de los datos.

## Rendimiento

PortsDani registró **59,75 FPS de media en combate** en una R36S Max con dArkOS4Clone y el perfil temporal de GPU de 300 MHz como mínimo. Pulsa **R3** para ver el contador mientras juegas.

El contador mide las presentaciones de imagen que realiza el port. En el registro, `present` indica las presentaciones por segundo y `ticks` mide los pasos internos del juego. La frecuencia objetivo de NTSC es de aproximadamente 59,94 Hz. Un promedio de 59,75 puede aparecer redondeado a 60 en pantalla.

### Perfil de GPU

En una XiFan R36Max compatible, el lanzador comprueba que el mínimo inicial sea 200 MHz, que el gobernador sea `simple_ondemand` y que el firmware ofrezca 300 MHz. Si se cumplen las condiciones y el sistema lo permite, solicita un mínimo temporal de 300 MHz durante la sesión.

El perfil supervisa la temperatura, solicita volver a 200 MHz al alcanzar 80 °C e intenta restaurar el mínimo original al salir. El firmware sigue controlando la frecuencia de la GPU. Para desactivar el ajuste, crea un archivo vacío llamado `sin_perfil_gpu.txt` dentro de `hokutonoken/`. Para volver a permitirlo, retira ese archivo con el juego cerrado.

## Qué se adaptó y qué se corrigió

### Código de PS2 y ejecución ARM64

El port se construyó específicamente para el ejecutable japonés `SLPM_666.60`. La herramienta de recompilación analizó 464.488 instrucciones, identificó 7.958 funciones y generó 128 unidades de código. El proyecto compila ese código para ARM64 con C++20 y optimizaciones para Cortex-A35.

La ejecución combina código recompilado con un intérprete para un intervalo concreto del juego. El entorno de PS2 se encarga de las llamadas del sistema, el acceso al disco, los mandos, el audio y la tarjeta de memoria. Esta especialización explica por qué el port requiere la edición exacta del disco.

### Sprites, escenarios y transparencias

- **Orden de dibujo.** Se aceleró la clasificación de listas de hasta 2.000 sprites, respetando la profundidad y el orden de los elementos que coinciden en la misma capa.
- **Registros vacíos.** El motor evita repetir trabajo sobre entradas de escena sin contenido, manteniendo las escrituras necesarias para el juego.
- **Texturas.** Se agruparon fragmentos de imagen en texturas compartidas y se reutilizaron datos ya cargados. Los bordes de cada fragmento se duplican para evitar que el muestreo alcance la imagen vecina.
- **Paletas y transferencias.** Se redujeron recargas de paletas y copias de memoria gráfica cuando los datos podían reutilizarse.
- **Auras y destellos.** Se corrigió el cuadrado translúcido que aparecía alrededor de algunos efectos en combate. El renderizador ahora tiene en cuenta el alfa del destino y separa la mezcla de color de la del canal alfa mediante `GL_DST_ALPHA` y `glBlendFuncSeparate`. La corrección se contrastó con capturas de referencia del renderizado por software.
- **Caché de texturas.** La limpieza da prioridad a las texturas que llevan varios fotogramas sin utilizarse. El motor puede reutilizar recursos pequeños para reducir las reservas de memoria y las esperas de la GPU.

### Pantalla y sonido

La imagen se genera en una superficie de **640 × 480** y se centra en **4:3**. En una pantalla de 640 × 480 ocupa todo el panel. En una de 720 × 720, la zona de juego mide 720 × 540 y quedan 90 píxeles arriba y abajo. Así se conserva el encuadre completo de la pelea y la proporción de los personajes.

La salida de sonido trabaja en estéreo a 48 kHz. Un búfer circular y un ajuste dinámico de la frecuencia de reproducción ayudan a mantener la continuidad del audio cuando varía el ritmo del juego. El lanzador respeta el sistema de audio configurado y puede usar ALSA.

### Preparación compacta sin pérdida

El preparador lee la ISO en bloques de 128 KiB, evita almacenar dos veces los bloques idénticos y comprime los que se benefician de ello. El índice permite al juego localizar cada sector del disco sin extraer la imagen entera en la consola.

| Medida | Resultado de la preparación verificada |
| --- | --- |
| Imagen de origen | 4.610.785.280 bytes · 4,29 GiB |
| Archivo `hokuto.p2d` | 545.498.178 bytes · 520,23 MiB |
| Ahorro de espacio en los datos del disco | 88,17 % |
| Bloques lógicos comprobados | 35.178 |
| Sectores virtuales de PS2 | 2.251.360 |
| Verificación de reconstrucción | SHA-256 idéntico al de la ISO de origen |

La comprobación reconstruyó el contenido completo del disco desde los bloques del paquete. Se conservan los datos originales y la consola solo necesita leer las partes que solicita el juego.

### Bibliotecas y compatibilidad

El lanzador busca el port junto al archivo `.sh` y en las rutas habituales de Ports, SD1, SD2, `.ports` y `EMU_DIR`. Los scripts `portcompat.sh` y `portlibs.sh` integran el entorno de PortMaster, seleccionan las bibliotecas y esperan al proceso del juego antes de devolver el control al menú.

Se comprueba primero si el cargador del firmware puede resolver las dependencias. Si falla esa comprobación, se utiliza el conjunto privado de `hokutonoken/compat/portlibs/` cuando es compatible. El paquete incluye el cargador ARM64 y bibliotecas de SDL2, ALSA, DRM, udev, zlib, GCC y glibc. El controlador gráfico sigue siendo el del sistema.

Durante la preparación se verificaron los **13 archivos ELF ARM64**, sus dependencias y las versiones de los símbolos. También se probaron las rutinas de copia de memoria en 9.828 casos con ARM64 emulado en PC, sin fallos en ese conjunto de pruebas.

## Solución de problemas

| Síntoma | Qué revisar |
| --- | --- |
| El juego no aparece en Ports | Comprueba que `Hokuto no Ken.sh` y `hokutonoken/` estén juntos dentro de `ports`, sin otra carpeta contenedora. Actualiza la lista de juegos si hace falta. |
| La tarjeta rechaza la ISO aunque tenga espacio | Si utilizas FAT32, prepara el archivo compacto en Windows. La ISO supera el tamaño permitido por archivo en ese formato. |
| El preparador indica que la ISO es incorrecta | Comprueba los 4.610.785.280 bytes y la huella SHA-256. Cambiar el nombre de otra edición no cambia el disco. |
| El preparador dice que ya existe `hokuto.p2d` | Conserva la pareja anterior en otra carpeta antes de repetir la preparación. |
| El juego vuelve al menú al abrirlo | Revisa que haya una sola ISO válida o los dos archivos compactos. Consulta el primer error de `ports.log`. |
| Se queda en negro | Espera a que finalice la primera verificación. Si se cierra, guarda el registro y revisa los mensajes de SDL, EGL y GLES. |
| Faltan bibliotecas | Vuelve a extraer la carpeta `compat` completa desde el mismo ZIP del port. Mantén las bibliotecas y el controlador del sistema en su ubicación original. |
| La partida no aparece | Comprueba la carpeta `state` de la instalación activa, especialmente si usas dos tarjetas. El archivo de la partida es `hokuto.ps2`. |
| El contador está oculto | Pulsa el stick derecho, R3. Al volver a abrir el juego empieza oculto. |

### Cómo informar de un fallo

Copia **`ports/hokutonoken/logs/ports.log`** justo después del problema. Al volver a iniciar el juego, el lanzador abre un registro nuevo. Si se generó `logs/misses.txt`, adjúntalo también. Si no aparece el registro del port, revisa `reports/ports.log` del sistema.

Puedes abrir una incidencia en GitHub con esta plantilla.

```text
Modelo de consola
Sistema y versión
Datos usados (ISO o P2D)
Modo de juego, personaje y rival
Pantalla o escenario
Pasos para reproducir el problema
Qué ocurrió con la imagen y el sonido
FPS mostrados con R3, si corresponde
Registro adjunto
```

Revisa el registro antes de publicarlo y oculta cualquier dato personal. Para informar del fallo basta con el registro y los pasos para reproducirlo. Conserva tu ISO, tus datos preparados y tus partidas en privado.

## Verificación de archivos

En Windows puedes calcular la huella de tu imagen con PowerShell. Sustituye la ruta de ejemplo por la de tu copia.

```powershell
Get-FileHash -LiteralPath "C:\Juegos\Hokuto SnSKR.iso" -Algorithm SHA256
```

**ISO japonesa admitida**

```text
a0dbc21778cb7c07b1b3f105af9a1aeaab89ded87f5d56fe39f79c783ab3f54c
```

**ZIP del port de esta revisión**

```text
2b59a4e2669d781223d2c86f0f01e8038f091dd7701e0fecf77d3331910d3e79
```

**Paquete compacto obtenido en la preparación de referencia**

```text
faf24db9cb2c54da7cf038f93190a5c1f76c71712624f2d28b0872d7d093290a
```

El preparador genera `hokuto.p2d.sha256` junto al archivo compacto. Mantén ambos archivos de la misma preparación. La comprobación de arranque utiliza la huella guardada en ese archivo.

## Créditos y licencias

- **Carátula** · Edición japonesa de PS2, [imagen de JapanZon](https://www.japanzon.com/en/game/34314-sega-hokuto-no-ken-fist-of-the-north-star-for-playstation-2-4974365831882.html).
- **PortsDani** · Adaptación para portátiles ARM64, optimizaciones, integración, preparador y pruebas.
- **Samir Nuri y exoteric33** · Base de recompilación y entorno de ejecución de PS2, `ps2-native-recomp`.
- **PortCompat y PortMaster** · Integración del lanzador, perfiles de mando y entorno de ejecución.

El port conserva los avisos de los componentes utilizados en `hokutonoken/compat/PS2-RUNTIME-LICENSE.txt`, `hokutonoken/compat/COPYING.txt` y `hokutonoken/compat/THIRD_PARTY.md`. Los derechos del juego, sus personajes, música y recursos pertenecen a sus respectivos titulares.

---

[Más proyectos de PortsDani](https://riosporteador124.github.io/ports-by-dani/)
