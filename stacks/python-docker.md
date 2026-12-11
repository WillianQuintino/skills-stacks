# Stack: Python, FastAPI & Docker

> APIs, CLIs e workers Python (`uv`, FastAPI, Typer, Pytest) empacotados com Docker/Coolify.

## Skills
- `martinffx/python-skills`

## Notas / Regras extras
- Gerenciar dependências com `uv`, validar código com `ruff format` / `ruff check` e isolar testes com `pytest`.
- Em Docker, usar builds multi-stage, cache de dependências antes de copiar o código-fonte e container non-root sempre que possível.
- Para adicionar novas skills de FastAPI/Docker: rode `npx skills find fastapi` ou `npx skills find docker` e adicione a linha em `## Skills`.
