# AGENTS.md

本仓库的 agent 指令见 **[`.github/copilot-instructions.md`](.github/copilot-instructions.md)**（含「编辑器按钮（trigger 值）强制规范」）。

按钮编号规范与新增流程的完整版在 `节奏地图开发文档/编辑器实现.md` 的《trigger值》一节；
高频踩坑速查在 `节奏地图开发文档/AI常见问题.md`。

> 本文件只是入口指针；改按钮值/守卫/分支前请务必读上面两处，不要凭记忆写值。

## Spyglass 认识 mod 指令（`spyglass.json` + `commands.json`）

Spyglass 默认只认原版命令表，所以本 mod 的 `/playmusic`、`/pausemusic`、`/rhythm_axe_mod`，
以及被 TickCommandMixin 改过参数的 `/tick rate`，都会在 `.mcfunction` 里标「Expected ...」。
仓库根目录这两份文件就是为此：

- `spyglass.json` 的 `env.mcmetaSummaryOverrides.commands` 指向 `./commands.json`，
  `"replace": false` ⇒ 与官方 26.3 汇总**深度合并**（只覆盖出现的 key，其余原版指令照旧）。
- `commands.json` = mod 的指令子树。**mod 指令或参数变了要同步改它**；
  生成脚本是 `scripts/gen_commands_json.py`（`scripts/` 不进 git，脚本丢了就照
  `commands.json` 现有结构手写，格式说明见脚本文件头注释）。

要点：

- `argument` 节点写 `"parser"` + `"properties"`。注意不是 misode/mcmeta 那份的
  `"argument": {...}` —— 那是旧格式，靠 Spyglass 内部迁移，别直接抄。
- `permissions` 的 `level` 用**名字**（`normal` / `gamemasters` / `admins` / …），不是数字。
- 覆盖 `/tick rate` 时必须带 `properties`（`{"type": "word"}`），否则官方那份 `min/max` 会残留下来。
- 改完在命令面板跑 **Spyglass: Reset Project Cache**（或重开窗口）才会重新读；
  之后 `data/rhythm_axe/function/**` 里用到 mod 指令的行不应再报错。
