# Stack: Electron & TypeScript

> Aplicativos desktop em Electron com TypeScript e interface React/Web.

## Skills
- `Mindrally/skills --skill typescript`
- `vercel-labs/agent-skills --skill vercel-react-best-practices`

## Notas / Regras extras
- Manter `contextIsolation: true`, `sandbox: true` e `nodeIntegration: false`, expondo APIs tipadas exclusivamente via `contextBridge.exposeInMainWorld`.
- Para adicionar skills específicas de Electron: rode `npx skills find electron` e adicione em `## Skills`.
