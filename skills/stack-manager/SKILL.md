---
name: stack-manager
description: Gerencia e instala grupos (stacks) de skills a partir do repositório WillianQuintino/skills-stacks (ex.: tauri, react-native, nextjs, flutter, python-docker, electron, bmad). Use quando o usuário pedir para instalar, atualizar, listar, criar ou editar uma stack de skills em um projeto.
---

# Stack Manager (`WillianQuintino/skills-stacks`)

Esta skill automatiza a instalação, atualização e manutenção de grupos (**stacks**) de skills versionados em Markdown no repositório **`WillianQuintino/skills-stacks`**.

## Repositório Fonte
- **Owner/Repo:** `WillianQuintino/skills-stacks`
- **Branch:** `main`
- **Pasta das stacks:** `stacks/<nome>.md`
- **URL Raw:** `https://raw.githubusercontent.com/WillianQuintino/skills-stacks/main/stacks/<nome>.md`

## Fluxo 1 — Instalar ou Atualizar uma Stack no Projeto

Quando o usuário disser algo como *"vou programar Tauri"*, *"instala a stack nextjs"* ou *"atualiza as skills de react-native"*:

1. **Ler a definição da stack** `stacks/<nome>.md`:
   - Se o MCP `github` (via MetaMCP) estiver disponível, use `get_file_contents` em `WillianQuintino/skills-stacks` (`path: "stacks/<nome>.md"`).
   - Caso contrário, leia via HTTP (`curl` / `Invoke-RestMethod`) na URL raw do GitHub:
     `https://raw.githubusercontent.com/WillianQuintino/skills-stacks/main/stacks/<nome>.md`
2. **Extrair cada item listado em `## Skills`** (linhas no formato `` - `owner/repo --skill nome` `` ou `` - `owner/repo` ``).
3. **Executar a instalação no diretório raiz do projeto atual** (ou globalmente com `-g` se o usuário pedir):
   - Para cada skill extraída:
     ```bash
     npx skills add <spec> -y
     ```
     *(adicione `-g` antes de `-y` se o escopo for global)*.
   - Se a stack tiver uma seção `## Comandos extras`, execute os comandos indicados conforme apropriado.
   - Se o usuário pediu para **atualizar** as skills existentes, execute também ao final:
     ```bash
     npx skills update
     ```
4. **Reportar o resultado** listando cada skill instalada/atualizada e qualquer erro encontrado.

## Fluxo 2 — Listar Stacks Disponíveis

Quando o usuário pedir *"quais stacks eu tenho?"* ou *"lista minhas stacks"*:
- Liste os arquivos em `stacks/` no repo `WillianQuintino/skills-stacks` (ignorando `_template.md`) usando o MCP `github` ou a API pública do GitHub (`https://api.github.com/repos/WillianQuintino/skills-stacks/contents/stacks`).

## Fluxo 3 — Criar ou Editar uma Stack (Adicionar / Remover Skills)

Quando o usuário pedir *"adiciona a skill X na stack tauri"*, *"remove Y de nextjs"* ou *"cria a stack Z"*:

1. Se o usuário descrever uma tecnologia sem o nome exato da skill, pesquise primeiro com `npx skills find <termo>` (verificando reputação e contagem de instalações em `skills.sh`).
2. Edite ou crie o arquivo `stacks/<nome>.md` mantendo o padrão simples:
   ```markdown
   # Stack: <Nome>

   > <Descrição curta>

   ## Skills
   - `owner/repo --skill nome-da-skill`

   ## Notas / Regras extras
   - ...
   ```
3. Salve diretamente no repositório `WillianQuintino/skills-stacks` usando a tool `create_or_update_file` do MCP `github` (via MetaMCP) — ou pergunte ao usuário se prefere fazer commit via `gh` / Git local.
