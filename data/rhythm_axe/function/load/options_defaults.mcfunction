# load/options_defaults：设置兜底 —— 编辑器判定 / 事件 / 音效（老存档无此项时补默认值）
# ★ 新增设置项兜底：options.editor_note_judge（编辑器试玩＝音符真实判定）默认开。
#   老存档 options_initialized 已置 1 ⇒ options/reset_options 不会再跑，故必须在此兜底；
#   仅在未定义时写入，不覆盖玩家在【判定：开/关】按钮上的改动
execute unless score editor_note_judge options matches 0..1 run scoreboard players set editor_note_judge options 1
# ★ 2026-09-23：options.editor_note_hitevents 已合并进 editor_play_events（同一个开关现在同时管【谱面事件点 events[]】
#   与【音符击打事件 hit_events】）。老存档若原来开过击打事件，把意图并进新开关，再清掉废弃的旧计分项。
execute if score editor_note_hitevents options matches 1 run scoreboard players set editor_play_events options 1
scoreboard players reset editor_note_hitevents options
# 兜底把 editor_play_events 落成明确值（0=不执行），避免计分项缺失时按钮状态显示错
execute unless score editor_play_events options matches 0..1 run scoreboard players set editor_play_events options 0
execute unless score note_hitsound options matches 1..6 run scoreboard players set note_hitsound options 1
execute unless score note_particle options matches 1..6 run scoreboard players set note_particle options 1
# ★ 2026-10-17 新增：options.hitsound_on（全局音符击打音效开关）默认开；老存档无此项 → 兜底 1
execute unless score hitsound_on options matches 0..1 run scoreboard players set hitsound_on options 1
