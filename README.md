# Mirror Status
- GitHub: https://github.com/BENDER35/sc_lab_win_loc
- GitLab: https://gitlab.com/BENDER_5000/sc_lab_win_loc

This project is mirrored between GitHub and GitLab for backup and accessibility.


[Español](README.md) · [English](README.en.md) · [Bable/Asturianu](README.ast.md)

> **Solo fines didácticos.** Usa este proyecto **únicamente en equipos de tu propiedad o con consentimiento explícito y por escrito del propietario**, y dentro de tu propia red local. No incluye ocultamiento, persistencia automática, evasión de antivirus ni salto de autenticación.

Este repositorio contiene un laboratorio pequeño y transparente para aprender **ciberseguridad defensiva y administración de sistemas**: configurar un servidor **OpenSSH** en Windows, conectarse desde **Linux o Windows** con claves criptográficas, entender el firewall, la autenticación y la limpieza posterior.

## ¿Qué hace?

| Componente | Función |
|---|---|
| `windows/setup-ssh-server.ps1` | Instala y configura OpenSSH Server en Windows, crea un usuario dedicado, instala tu clave pública, restringe el firewall a tu subred LAN y permite desinstalar todo con `-Uninstall`. |
| `scripts/generate-key.sh` | Genera un par de claves Ed25519 (privada + pública). |
| `client/connect.sh` | Cliente para Linux/macOS/WSL. |
| `client/connect.ps1` | Cliente para Windows (usa el `ssh.exe` incluido en Windows 10/11). |
| `docs/GUIA_DIDACTICA.*.md` | Guía paso a paso en español, inglés y bable/asturianu. |
| `.github/workflows/` + `.gitlab-ci.yml` | Espejo bidireccional automático GitHub ⇄ GitLab y releases. |

## Inicio rápido

```bash
# 1. Generar clave (en tu máquina de trabajo)
./scripts/generate-key.sh

# 2. Copiar keys/lab_ed25519.pub al equipo Windows de destino y, en ese equipo,
#    como Administrador:
#    powershell -ExecutionPolicy Bypass -File .\windows\setup-ssh-server.ps1 -PublicKeyPath .\lab_ed25519.pub

# 3. Conectar desde Linux/macOS
./client/connect.sh -H 192.168.1.50 -u labremote -k ./keys/lab_ed25519

# 4. Conectar desde otro Windows
powershell -ExecutionPolicy Bypass -File .\client\connect.ps1 -Host 192.168.1.50 -User labremote -Key .\keys\lab_ed25519
```

Para revertir los cambios en Windows:

```powershell
powershell -ExecutionPolicy Bypass -File .\windows\setup-ssh-server.ps1 -Uninstall
```

## Seguridad por diseño

- **Consentimiento**: el script debe ejecutarse manualmente con privilegios de administrador en el equipo destino.
- **Sin contraseñas**: `PasswordAuthentication no`; solo clave pública Ed25519.
- **Sin exposición a Internet**: regla de firewall limitada a la subred privada detectada (RFC1918). El cliente avisa si la IP no es privada.
- **Sin sigilo**: servicios, usuarios, reglas de firewall y archivos están documentados y se pueden eliminar.
- **Sin persistencia oculta**: el servicio arranca en `Manual` salvo que pases `-Autostart`.

## Documentación

- [Guía didáctica (español)](docs/GUIA_DIDACTICA.es.md)
- [Didactic guide (English)](docs/GUIA_DIDACTICA.en.md)
- [Guía didáctica (bable/asturianu)](docs/GUIA_DIDACTICA.ast.md)
- [Política de seguridad](SECURITY.md)
- [Reglas de convivencia](CODE_OF_CONDUCT.md)

## Espejo y releases

- GitHub (origen): `https://github.com/BENDER35/sc-lab-win-loc`
- GitLab (espejo): `https://gitlab.com/BENDER_5000/sc-lab-win-loc`
- Sincronización bidireccional automática mediante GitHub Actions + GitLab CI.
- Paquetes ZIP descargables en la pestaña *Releases* de GitHub.

## Licencia

MIT. Consulta [LICENSE](LICENSE).

## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`ver README`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/sc-lab-win-loc.cmd` / `windows/sc-lab-win-loc.ps1` | `powershell -ExecutionPolicy Bypass -File windows\sc-lab-win-loc.ps1 --list` · `windows\sc-lab-win-loc.cmd` |
| Android (APK) | `android/sc-lab-win-loc.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/sc-lab-win-loc.sh` | `bash termux/sc-lab-win-loc.sh --install` · `bash termux/sc-lab-win-loc.sh --list` · `bash termux/sc-lab-win-loc.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/sc-lab-win-loc · GitLab: https://gitlab.com/BENDER_5000/sc-lab-win-loc
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
