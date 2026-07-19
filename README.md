# Claude Skills Setup

Backup e guia de reinstalação das minhas **skills, plugins, comandos e agentes** do
[Claude Code](https://claude.com/claude-code). Serve para replicar o mesmo ambiente
em outro computador.

## O que está incluído

| Arquivo | Conteúdo |
|---|---|
| [`SKILLS.md`](SKILLS.md) | Lista completa: 18 skills do claude-mem, 278 skills + 94 comandos + 67 agentes do ECC |
| [`install.sh`](install.sh) | Script que instala os marketplaces e os plugins de uma vez |

## Como funciona

No Claude Code, **skills não são instaladas uma a uma** — elas vêm empacotadas
dentro de *plugins*, e plugins vêm de *marketplaces* (repositórios git). Ou seja:

```
marketplace (repo git)  ──►  plugin  ──►  dezenas de skills/comandos/agentes
```

Instalando os 2 plugins abaixo, você recebe **todas as ~296 skills automaticamente**.

## Plugins instalados

| Plugin | Versão | Marketplace | Origem |
|---|---|---|---|
| **ecc** | 2.0.0 | `ecc` | https://github.com/affaan-m/ECC |
| **claude-mem** | 13.11.0 | `thedotmack` | https://github.com/thedotmack/claude-mem |

## Instalação no outro computador

### Opção A — script

```bash
./install.sh
```

### Opção B — manual (linha de comando)

```bash
claude plugin marketplace add https://github.com/affaan-m/ECC.git
claude plugin marketplace add thedotmack/claude-mem
claude plugin install ecc@ecc
claude plugin install claude-mem@thedotmack
```

### Opção C — dentro do Claude Code (modo interativo)

```
/plugin marketplace add https://github.com/affaan-m/ECC.git
/plugin marketplace add thedotmack/claude-mem
/plugin install ecc@ecc
/plugin install claude-mem@thedotmack
```

Depois de instalar, confira com `/plugin` → **Manage plugins** se os dois estão
ativados.

## Observações importantes

- **Memória do claude-mem não é portável pelos plugins.** O claude-mem guarda o
  histórico das suas sessões localmente em `~/.claude`. Instalar o plugin no outro
  PC começa do zero — a não ser que você use o recurso de `cloud-sync` dele.
- **O ECC usa hooks** (ex: o *GateGuard*, que pede justificativa antes de comandos).
  Se atrapalhar, dá para desligar com `ECC_GATEGUARD=off` ou configurando
  `ECC_DISABLED_HOOKS`.
- **Ponytail não está instalado.** Foi apenas avaliado; se quiser adicionar no
  futuro, veja https://github.com/DietrichGebert/ponytail.

---

_Gerado a partir do ambiente local em `~/.claude/plugins`._
