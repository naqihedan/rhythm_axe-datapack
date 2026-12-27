# 面板【粘贴】：剪贴板信息写入暂存副本并刷新面板
execute unless data storage rhythm_axe:maps.editor timing_clip run tellraw @s [{"text":"[编辑器] 剪贴板为空，先复制一个时间点","color":"red"}]
execute unless data storage rhythm_axe:maps.editor timing_clip run return fail
data modify storage rhythm_axe:prop timing_settings set from storage rhythm_axe:maps.editor timing_clip
data remove storage rhythm_axe:prop timing_settings.time
data remove storage rhythm_axe:prop timing_settings.music_time
data remove storage rhythm_axe:prop timing_settings.compensation
data remove storage rhythm_axe:prop timing_settings.legacy_ms
data remove storage rhythm_axe:prop timing_settings.legacy_step
data remove storage rhythm_axe:prop timing_settings.legacy_length
data remove storage rhythm_axe:prop timing_settings.anchor_round
data remove storage rhythm_axe:prop timing_settings.mode
data remove storage rhythm_axe:prop timing_settings.duration_ms
data remove storage rhythm_axe:prop timing_settings.remainder_ms
data remove storage rhythm_axe:prop timing_settings.extra_tick
data remove storage rhythm_axe:prop timing_settings.compensation_ticks
data modify storage rhythm_axe:maps.editor editing.temp merge from storage rhythm_axe:prop timing_settings
tellraw @s [{"text":"[编辑器] 已粘贴时间点信息","color":"green"}]
function rhythm_axe:editor/menu/timing/panel/timing_panel
