# Skills Stacks — Catálogo Pessoal de Stacks de Skills

Repositório pessoal de grupos (**stacks**) de skills para agentes de IA (Antigravity, Claude Code, Cursor, Codex, etc.), organizado com **1 arquivo Markdown por stack** — fácil de ler, editar direto no GitHub ou atualizar conversando com o agente via MCP `github` (MetaMCP).

## Stacks Disponíveis

| Stack | Arquivo | Tecnologias |
|---|---|---|
| `tauri` | [stacks/tauri.md](stacks/tauri.md) | Tauri v2, React, Vite, Rust, Web Design |
| `react-native` | [stacks/react-native.md](stacks/react-native.md) | Expo, EAS, React Native (Callstack + Software Mansion) |
| `nextjs` | [stacks/nextjs.md](stacks/nextjs.md) | Next.js, Vercel React Best Practices, Web Design, Frontend Design |
| `flutter` | [stacks/flutter.md](stacks/flutter.md) | Flutter, Dart |
| `python-docker` | [stacks/python-docker.md](stacks/python-docker.md) | Python (`uv`), FastAPI, Pytest, Docker |
| `electron` | [stacks/electron.md](stacks/electron.md) | Electron, TypeScript, React |
| `bmad` | [stacks/bmad.md](stacks/bmad.md) | BMAD Method (planejamento e engenharia com agentes) |

## Instalação Rápida (1 única vez por máquina)

Instale a skill **`stack-manager`** globalmente para que qualquer agente saiba ler, instalar e atualizar suas stacks:

```bash
npx skills add WillianQuintino/skills-stacks -g -y
```

Depois disso, em qualquer projeto novo, basta pedir ao agente:
- *"Vou programar Tauri, instala a stack `tauri` aqui"*
- *"Aplica a stack `react-native` e atualiza as skills"*
- *"Adiciona a skill `owner/repo --skill nome` na stack `nextjs`"*
- *"Cria uma nova stack `directus` com as skills X e Y"*

## Uso Direto no Terminal (sem IA)

### PowerShell (Windows)
```powershell
.\scripts\instalar-stack.ps1 tauri
.\scripts\instalar-stack.ps1 nextjs -Atualizar
.\scripts\instalar-stack.ps1 react-native -Global
```

### Bash / Zsh (Linux / macOS)
```bash
./scripts/instalar-stack.sh tauri
./scripts/instalar-stack.sh nextjs --atualizar
./scripts/instalar-stack.sh react-native --global
```

## Como Adicionar ou Editar uma Stack

1. Abra qualquer arquivo em `stacks/` (ou copie `stacks/_template.md`).
2. Na seção `## Skills`, adicione **1 linha por skill** no formato:
   ```markdown
   - `owner/repo --skill nome-da-skill`
   ```
   *(ou apenas `- \`owner/repo\`` para instalar todas as skills daquele repositório)*.
3. Para descobrir novas skills no catálogo aberto:
   ```bash
   npx skills find <termo>
   ```
