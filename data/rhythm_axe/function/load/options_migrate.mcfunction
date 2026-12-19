# load/options_migrate：设置迁移 —— 挥砍动画一次性迁移、废弃键清理、audio_align 合并
# ★ 2026-10-14：实验性挥砍动画 swing_anim 默认值 1 → 0（自定义 item_model 挥砍动画改称「实验性」，
#   默认关、需手动开；关 = 退回原版 /swing 挥手臂）。老存档 options_initialized 已置 1 ⇒
#   options/reset_options 不会再跑，故这里做**一次性迁移**（swing_default_v1 哨兵）：
#   强制归 0 一次，之后保留玩家手动改的值（否则每次 /reload 都会把玩家刚打开的实验动画打回关）。
execute unless score swing_default_v1 const matches 1 run scoreboard players set swing_anim options 0
scoreboard players set swing_default_v1 const 1
# ★ 2026-09-29：options.song_progress_color（全局进度条颜色）已废弃 → 颜色改用谱面字段 progress_color
#   （见 play/init_game）；老存档残留的这个计分项在这里清掉，免得以后误以为它还在生效
scoreboard players reset song_progress_color options
# ★ 2026-09-29：options.editor_timeline_length（时间轴显示长度）已废弃 → 该设置从未被读取
#   （mod 时间轴长度由客户端按屏幕宽度上报，见 工具组件.md）；老存档残留计分项在这里清掉
scoreboard players reset editor_timeline_length options
# ★ 2026-09-29：options.editor_event_per_page（每页事件数）已废弃 → 事件列表写死每页 5 行；清残留
scoreboard players reset editor_event_per_page options
# ★ 2026-09-29：options.audio_align（音乐自动对齐游戏）由 editor_audio_align / play_audio_align 合并而来。
#   老存档：两个旧键只要有一个是 1 就把新键置 1（保住玩家原本的意图），再清掉废弃计分项；最后兜底为 1
#   （老存档 options_initialized 已置 1 ⇒ options/reset_options 不会再跑，必须在此兜底）
execute if score editor_audio_align options matches 1 run scoreboard players set audio_align options 1
execute if score play_audio_align options matches 1 run scoreboard players set audio_align options 1
scoreboard players reset editor_audio_align options
scoreboard players reset play_audio_align options
execute unless score audio_align options matches 0..1 run scoreboard players set audio_align options 1
