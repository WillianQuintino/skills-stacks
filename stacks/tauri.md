# Stack: Tauri (Desktop & Mobile)

> Aplicações desktop/mobile com Tauri v2, frontend React/Vite/TypeScript e backend Rust.

## Skills
- `vercel-labs/agent-skills --skill vercel-react-best-practices`
- `vercel-labs/agent-skills --skill web-design-guidelines`
- `pedronauck/skills --skill tauri-v2`
- `pedronauck/skills --skill rust-best-practices`

## Notas / Regras extras
- Priorizar padrões do Tauri v2 (`capabilities.json`, IPC seguro com `invoke`/`emit` e estado gerenciado).
- Em Rust, evitar `.unwrap()`/`.expect()` em produção; preferir `thiserror` / `anyhow` e rodar `cargo clippy`.
