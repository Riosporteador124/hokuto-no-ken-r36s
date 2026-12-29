#!/usr/bin/env bash
set -euo pipefail
export PM_SCRIPTNAME="${PM_SCRIPTNAME:-${0##*/}}"
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
real=$(readlink -f -- "$0" 2>/dev/null || printf '%s' "$0")
root=
for base in "$here" "$(dirname -- "$real")" "${HM_PORTS_DIR:-}" "${PORTS_DIR:-}" "${GAMEDIR:-}" "${EMU_DIR:-}" "/${directory:-}" "${ROM_DIR:-}" /roms2 /roms /opt/roms /userdata/roms /storage/roms /storage/roms2 /mnt/mmc/Roms /mnt/SDCARD/Roms /mnt/SDCARD/Data /mnt/union/ROMS /mnt/usb/roms; do
 [[ -n $base ]] || continue
 for candidate in "$base/hokutonoken" "$base/.ports/hokutonoken" "$base/ports/hokutonoken" "$base/Ports/hokutonoken" "$base/PORTS/hokutonoken" "$base/PORTS (PORTS)/hokutonoken" "$base/../hokutonoken" "$base";do
  if [[ -f "$candidate/hokuto" && -r "$candidate/compat/portcompat.sh" ]];then root=$(CDPATH= cd -- "$candidate" && pwd -P); break 2; fi
 done
done
[[ -n $root ]] || { echo 'Falta la carpeta hokutonoken' >&2;exit 2; }
cd -- "$root"
mkdir -p logs state
exec >logs/ports.log 2>&1
echo 'Hokuto no Ken - SLPM_666.60 - Linux ARM64'
[[ $(uname -m) == aarch64 ]] || { echo 'Se necesita ARM64'; exit 2; }
source "$root/compat/portcompat.sh"
portcompat_detect
portcompat_load_control N
portcompat_controls /opt/inttools/gamecontrollerdb.txt
portcompat_apply_backends
if declare -F pm_gptokeyb_finish >/dev/null; then pm_gptokeyb_finish(){ :; }; fi
trap 'portcompat_finish || true' EXIT
if [[ -z ${PULSE_SERVER:-} && ! -S ${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/pulse/native && ! -S ${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/pipewire-0 ]];then export SDL_AUDIODRIVER=${SDL_AUDIODRIVER:-alsa};fi
export SDL_RENDER_DRIVER=opengles2
shopt -s nullglob nocaseglob
isos=("$root"/gamedata/*.iso)
shopt -u nocaseglob nullglob
if (( ${#isos[@]} == 1 )); then
 disc=${isos[0]}
 size=4610785280
 expected=a0dbc21778cb7c07b1b3f105af9a1aeaab89ded87f5d56fe39f79c783ab3f54c
elif (( ${#isos[@]} == 0 )) && [[ -s "$root/gamedata/hokuto.p2d" && -s "$root/gamedata/hokuto.p2d.sha256" ]]; then
 disc="$root/gamedata/hokuto.p2d"
 read -r expected _ < "$root/gamedata/hokuto.p2d.sha256" || [[ -n "$expected" ]]
 [[ $expected =~ ^[0-9a-f]{64}$ ]] || { echo 'Falta la firma del disco preparado.';exit 4; }
 size=$(stat -c %s "$disc")
else
 echo 'Se requiere una sola ISO NTSC-J en gamedata o el paquete creado con preparar_pc.py.'
 exit 4
fi
[[ $(stat -c %s "$disc") == "$size" ]] || { echo 'Tamano de disco incorrecto.';exit 4; }
stamp=$(stat -c '%s %y %z' "$disc")
if [[ ! -s "$root/state/disc.ok" || $(cat "$root/state/disc.ok") != "$expected $stamp" ]];then
 echo 'Comprobando datos. Espera a que termine la primera lectura.'
 digest=$(sha256sum <"$disc")
 [[ ${digest%% *} == "$expected" ]] || { echo 'La imagen no coincide con la requerida o la copia esta incompleta.';exit 5; }
 printf '%s %s\n' "$expected" "$stamp" >"$root/state/disc.tmp"
 mv -f -- "$root/state/disc.tmp" "$root/state/disc.ok"
fi
chmod +x "$root/hokuto" 2>/dev/null || true
portcompat_before_exec "$root/hokuto"
source "$root/compat/portlibs.sh"
portlibs_select "$root" "$root/hokuto"
ulimit -c 0
ulimit -s 16384 || :
unset CSS_PROFILE PS2_TIME PS2_TRACE_DISPLAY PS2_TRACE_DRAWS PS2_VU_RECORD PS2_VU0_RECORD
export CSS_HANDHELD=1 PS2_GS=cpu PS2_INTERP_RANGE=002FC380,02000000
if [[ -z ${PS2_SOFTWARE:-} ]];then export CSS_GL=1;else unset CSS_GL;fi
cd "$root/state"
if [[ ! -e "$root/state/hokuto.ps2" ]]; then
  gzip -dc "$root/compat/blank.ps2.gz" > "$root/state/.init-card" || exit 7
  [[ $(stat -c %s "$root/state/.init-card") == 8650752 ]] || exit 7
  mv -n "$root/state/.init-card" "$root/state/hokuto.ps2"
fi
# Device-specific, session-only GPU floor. The firmware still owns its
# governor, max frequency and thermal limits. Start only after GLES is ready.
gpu=/sys/class/devfreq/ff400000.gpu
thermal=/sys/class/thermal/thermal_zone0/temp
profile=0
if [[ ! -e "$root/sin_perfil_gpu.txt" && -r /proc/device-tree/model && -r "$gpu/min_freq" && -r "$thermal" ]] &&
   grep -aq 'XiFan R36Max' /proc/device-tree/model &&
   [[ $(cat "$gpu/min_freq") == 200000000 && $(cat "$gpu/governor") == simple_ondemand ]] &&
   grep -qw 300000000 "$gpu/available_frequencies" && command -v sudo >/dev/null 2>&1; then
 profile=1
 export PORT_GAME_GPU=1
fi
monitor_game(){
 local line floor=200000000 next temp done=0
 apply_floor(){
   [[ $floor != "$1" ]] || return 0
   [[ $(cat "$gpu/min_freq" 2>/dev/null) == "$floor" ]] || { done=1; return 0; }
   if printf '%s\n' "$1" | sudo -n tee "$gpu/min_freq" >/dev/null 2>&1; then
    floor=$1
    echo "[gpu] min_freq=$floor"
   else
    done=1
   fi
 }
 trap 'apply_floor 200000000 || :' EXIT
 trap 'exit 1' HUP INT TERM
 while IFS= read -r line; do
   printf '%s\n' "$line"
   case "$line" in
     "[arm] field="*)
       if (( !done )); then
         [[ $line =~ field=([0-9]+) ]] && (( BASH_REMATCH[1] >= 500 )) || continue
         read -r temp <"$thermal" || temp=999999
         next=$floor
         if ((temp>=80000)); then next=200000000
         elif ((temp>=78000)); then next=300000000
         elif ((temp<74000)); then next=300000000
         fi
         apply_floor "$next"
       fi
       ;;
     "[ee] halted"*|"[ee] stopped"*|"[arm] graphics idle"*|"[crash]"*)
       done=1
       apply_floor 200000000
       ;;
   esac
 done
 apply_floor 200000000
 trap - EXIT
}

if (( profile ));then
 "${PORTLIBS_RUN[@]}" --disc "$disc" --ntsc --game-dir "$root/state" --quick-dir "$root/state" --memcard "$root/state/hokuto.ps2" --no-record --frame-every 0 --misses "$root/logs/misses.txt" 2>&1 | monitor_game
else
 "${PORTLIBS_RUN[@]}" --disc "$disc" --ntsc --game-dir "$root/state" --quick-dir "$root/state" --memcard "$root/state/hokuto.ps2" --no-record --frame-every 0 --misses "$root/logs/misses.txt"
fi
