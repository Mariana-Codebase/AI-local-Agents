# AI local Agents

Modelos de lenguaje para correr agentes en local, sin nube y sin Hugging Face. El primero es
Qwen3.5-4B en GGUF (cuantización Q4_K_M), el que usa Wikey para su chat cuando no hay Ollama.

## Qwen3.5-4B-Q4_K_M.gguf

| Dato | Valor |
|---|---|
| Modelo | Qwen3.5 4B (Alibaba Qwen), solo texto |
| Formato | GGUF v3, arquitectura `qwen35`, file_type 15 (Q4_K_M) |
| Tamaño | 2.648.593.216 bytes (2,47 GiB) |
| SHA-256 | `a9d0a3e1d8c91732a3812becd31f8d4a8ff57414903f226306069f0437e2ac50` |
| Origen | `ollama pull qwen3.5:4b` (Ollama 0.40.22), el blob tal cual, sin modificar |
| Licencia | Apache 2.0, ver `NOTICE` |

GitHub no acepta archivos de más de 2 GiB ni en el repositorio ni en una release, así que el modelo va
partido en dos en la release `qwen3.5-4b-q4km`. Las partes se pegan en orden y el resultado se comprueba
contra el SHA-256 de arriba.

### Bajarlo y armarlo

Windows (PowerShell), en una carpeta vacía:

```powershell
gh release download qwen3.5-4b-q4km -R Mariana-Codebase/AI-local-Agents
.\join.ps1
```

Linux o macOS:

```bash
gh release download qwen3.5-4b-q4km -R Mariana-Codebase/AI-local-Agents
sh join.sh
```

Los dos scripts van también en la release. Juntan `Qwen3.5-4B-Q4_K_M.gguf.part1` y `.part2`, calculan el
SHA-256 del archivo completo y fallan si no coincide.

### Usarlo

- **Wikey**: copiar el `.gguf` a la carpeta `llm/` (dejar uno solo ahí). Wikey arranca su llama-server con él.
- **llama.cpp**: `llama-server -m Qwen3.5-4B-Q4_K_M.gguf -c 4096 --reasoning-budget 0`
- **GGUF Loader, Jan o LM Studio**: importar el archivo como modelo local.
- **Ollama**: no hace falta este archivo, `ollama pull qwen3.5:4b` baja el mismo.

En CPU pide unos 3,5 GB de RAM libres. Con una RTX 4050 da unos 48 tokens por segundo; la primera
respuesta después de cargarlo tarda mientras la tarjeta se prepara.
