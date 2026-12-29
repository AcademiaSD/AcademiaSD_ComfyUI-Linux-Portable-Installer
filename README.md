# ComfyUI Portable Installer for Linux

**Portable [ComfyUI](https://github.com/Comfy-Org/ComfyUI) for Linux, powered by [uv](https://github.com/astral-sh/uv).** It has its own Python and leaves the Python of your system alone: everything stays inside one folder.

By [AcademiaSD](https://www.youtube.com/@Academia_SD) · [Español](#español) · [Windows version](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Windows-Portable-Installer) · [Mac version (beta)](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Mac-Portable-Installer)

> Community installer, not an official ComfyUI project.

## Requirements

- 64-bit Linux (glibc) with `git` and `curl` or `wget`, and 20 GB of free space on a Linux drive (not exFAT).
- The driver of your GPU. NVIDIA RTX: version 580 or newer.

| GPU | PyTorch |
|---|---|
| NVIDIA RTX | CUDA 13.0 |
| NVIDIA GTX 10 and older | CUDA 12.6 |
| AMD RDNA2 or newer | ROCm |
| Intel Arc | XPU |
| Others | CPU |

> Tested on Ubuntu 26.04 (WSL2) with an NVIDIA RTX 5080 and in CPU mode. AMD, Intel, GTX 10 and other distributions follow the official instructions but have not been tested yet: reports are welcome.

## Install

Extract everything into an empty folder and open a terminal there:

```bash
bash 1_install.sh
./run_comfyui.sh
```

## Files

| File | What it does |
|---|---|
| `1_install.sh` | Installs ComfyUI from scratch, with ComfyUI-Manager |
| `2_install_sageattention.sh` | Optional: SageAttention (NVIDIA RTX 20 or newer, needs `gcc` and `libc6-dev`) |
| `3_edit_model_paths.sh` | Use models from Forge, A1111, another ComfyUI or a central folder |
| `4_launch_options.sh` | Launch options with check boxes and an AUTO button |
| `5_convert_old_comfyui.sh` | Converts or repairs an old installation (`venv` or conda) |
| `6_extra_tools.sh` | Menu: install a custom node from its URL, or the ComfyUI MCP for AI agents |
| `update_comfyui.sh` | Updates ComfyUI |

The editors open in your browser and only accept connections from the same computer. On a server they show the address to use with `ssh -L`.

Options for scripts: `--yes` (no questions), `--gpu nvidia|nvidia-legacy|amd|intel|cpu`, `--lang en|es`.
To use ComfyUI from other devices on your network: `./run_comfyui.sh --listen`. Anyone on that network will be able to use it.

## Extra tools

Run `bash 6_extra_tools.sh` and choose an option (option 3 switches between English and Spanish):

1. **Install a custom node from its URL**, with or without `.git` (for example `https://github.com/AcademiaSD/comfyui_AcademiaSD`). It also installs the packages of the node without replacing your PyTorch. If the node is already installed, it offers to update it. Custom nodes run code on your computer: install only those you trust.
2. **Install or update the ComfyUI MCP**, to control your ComfyUI from Claude Code, Codex, Claude Desktop, Cursor and other AI agents. It installs the official [comfy-mcp](https://github.com/Comfy-Org/comfy-mcp) (beta) in its own environment and shows the data to connect your agent, also saved in `_tools/mcp/MCP_connection.txt`.
   - Most agents start the MCP by themselves: no IP, user or password.
   - For agents that ask for a URL, start `./run_mcp_server.sh` and use `http://127.0.0.1:8765/mcp` (Streamable HTTP). It has no password, so it only accepts connections from the same computer.
   - ComfyUI must be open. If you move the folder, run the option again.

Without the menu: `--node-url URL` or `--install-mcp`.

## Convert an old installation

Close ComfyUI, extract these files **next to** your `ComfyUI` folder (not inside it) and run:

```bash
bash 5_convert_old_comfyui.sh
# with conda:
bash 5_convert_old_comfyui.sh --old-env ~/miniconda3/envs/NAME
```

Models, custom nodes, inputs, outputs and workflows are kept. The old `venv` is moved to `_old/`, not deleted, and goes back to its place if ComfyUI cannot start (the ComfyUI code update is not reverted). A conda environment is only read.

## Other versions

| System | Repository | Download |
|---|---|---|
| Windows | [AcademiaSD_ComfyUI-Windows-Portable-Installer](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Windows-Portable-Installer) | [ZIP](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Windows-Portable-Installer/archive/refs/heads/main.zip) |
| Mac (beta) | [AcademiaSD_ComfyUI-Mac-Portable-Installer](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Mac-Portable-Installer) | [ZIP](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Mac-Portable-Installer/archive/refs/heads/main.zip) |

---

## Español

**ComfyUI portable para Linux, gracias a [uv](https://github.com/astral-sh/uv).** Lleva su propio Python y no toca el del sistema: todo queda dentro de una carpeta.

> Instalador de la comunidad, no es un proyecto oficial de ComfyUI.

### Requisitos

- Linux de 64 bits (glibc) con `git` y `curl` o `wget`, y 20 GB libres en un disco de Linux (no exFAT).
- El driver de tu GPU. NVIDIA RTX: versión 580 o superior.

> Probado en Ubuntu 26.04 (WSL2) con una NVIDIA RTX 5080 y en modo CPU. AMD, Intel, GTX 10 y otras distribuciones siguen las instrucciones oficiales, pero aún no se han probado: cuéntanos cómo te va.

### Instalación

Descomprime todo en una carpeta vacía y abre ahí un terminal:

```bash
bash 1_install.sh
./run_comfyui.sh
```

### Archivos

| Archivo | Para qué sirve |
|---|---|
| `1_install.sh` | Instala ComfyUI desde cero, con ComfyUI-Manager |
| `2_install_sageattention.sh` | Opcional: SageAttention (NVIDIA RTX 20 o superior, necesita `gcc` y `libc6-dev`) |
| `3_edit_model_paths.sh` | Usa los modelos de Forge, A1111, otro ComfyUI o una carpeta central |
| `4_launch_options.sh` | Opciones de lanzamiento con casillas y botón AUTO |
| `5_convert_old_comfyui.sh` | Convierte o repara una instalación antigua (`venv` o conda) |
| `6_extra_tools.sh` | Menú: instalar un custom node con su URL, o el MCP de ComfyUI para agentes de IA |
| `update_comfyui.sh` | Actualiza ComfyUI |

Los editores se abren en el navegador y solo aceptan conexiones del propio equipo. En un servidor muestran la dirección para usarlos con `ssh -L`.

Para usar ComfyUI desde otros dispositivos de tu red: `./run_comfyui.sh --listen`. Cualquiera en esa red podrá usarlo.

### Herramientas extra

Ejecuta `bash 6_extra_tools.sh` y elige una opción (la 3 cambia entre español e inglés):

1. **Instalar un custom node con su URL**, con o sin `.git` (por ejemplo `https://github.com/AcademiaSD/comfyui_AcademiaSD`). También instala los paquetes del nodo sin cambiar tu PyTorch. Si ya está instalado, ofrece actualizarlo. Los custom nodes ejecutan código en tu equipo: instala solo los que sean de confianza.
2. **Instalar o actualizar el MCP de ComfyUI**, para controlar tu ComfyUI desde Claude Code, Codex, Claude Desktop, Cursor y otros agentes de IA. Instala el oficial [comfy-mcp](https://github.com/Comfy-Org/comfy-mcp) (beta) en su propio entorno y muestra los datos para conectar tu agente, que también guarda en `_tools/mcp/MCP_connection.txt`.
   - La mayoría de agentes inician el MCP ellos mismos: sin IP, usuario ni contraseña.
   - Para los agentes que piden una URL, inicia `./run_mcp_server.sh` y usa `http://127.0.0.1:8765/mcp` (Streamable HTTP). No tiene contraseña, por eso solo acepta conexiones del mismo equipo.
   - ComfyUI tiene que estar abierto. Si mueves la carpeta, repite la opción.

Sin menú: `--node-url URL` o `--install-mcp`.

### Convertir una instalación antigua

Cierra ComfyUI, descomprime estos archivos **al lado** de tu carpeta `ComfyUI` (no dentro) y ejecuta:

```bash
bash 5_convert_old_comfyui.sh
# con conda:
bash 5_convert_old_comfyui.sh --old-env ~/miniconda3/envs/NOMBRE
```

Se conservan modelos, nodos, inputs, outputs y workflows. El `venv` antiguo pasa a `_old/`, no se borra, y vuelve a su sitio si ComfyUI no puede arrancar (la actualización del código de ComfyUI no se deshace). Un entorno de conda solo se lee.

### Otras versiones

| Sistema | Repositorio | Descarga |
|---|---|---|
| Windows | [AcademiaSD_ComfyUI-Windows-Portable-Installer](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Windows-Portable-Installer) | [ZIP](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Windows-Portable-Installer/archive/refs/heads/main.zip) |
| Mac (beta) | [AcademiaSD_ComfyUI-Mac-Portable-Installer](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Mac-Portable-Installer) | [ZIP](https://github.com/AcademiaSD/AcademiaSD_ComfyUI-Mac-Portable-Installer/archive/refs/heads/main.zip) |
