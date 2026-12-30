#arg:cursor
# 初始化暂存副本 panel_temp：从当前工作副本复制根字段（剔除 id/notes/timing_points/events/highest_score，
# 以及旧版残留字段 spawn_pos/author，防止保存时覆盖其他操作的数据）
data remove storage rhythm_axe:title_editor draft
data modify storage rhythm_axe:maps.editor panel_temp set value {}
$data modify storage rhythm_axe:maps.editor panel_temp set from storage rhythm_axe:maps.editor history[$(cursor)]
data remove storage rhythm_axe:maps.editor panel_temp.id
data remove storage rhythm_axe:maps.editor panel_temp.notes
data remove storage rhythm_axe:maps.editor panel_temp.timing_points
data remove storage rhythm_axe:maps.editor panel_temp.events
data remove storage rhythm_axe:maps.editor panel_temp.highest_score
# 撤销操作名属于编辑历史，不参与谱面设置暂存
data remove storage rhythm_axe:maps.editor panel_temp._op
data remove storage rhythm_axe:maps.editor panel_temp.spawn_pos
data remove storage rhythm_axe:maps.editor panel_temp.author
# 旧谱面可能缺新字段，补缺省值（保证面板显示与保存字段完整）
execute unless data storage rhythm_axe:maps.editor panel_temp.spawn_x run data modify storage rhythm_axe:maps.editor panel_temp.spawn_x set value 0.0d
execute unless data storage rhythm_axe:maps.editor panel_temp.spawn_y run data modify storage rhythm_axe:maps.editor panel_temp.spawn_y set value 0.0d
execute unless data storage rhythm_axe:maps.editor panel_temp.spawn_z run data modify storage rhythm_axe:maps.editor panel_temp.spawn_z set value 0.0d
execute unless data storage rhythm_axe:maps.editor panel_temp.spawn_yaw run data modify storage rhythm_axe:maps.editor panel_temp.spawn_yaw set value 0.0d
execute unless data storage rhythm_axe:maps.editor panel_temp.spawn_pitch run data modify storage rhythm_axe:maps.editor panel_temp.spawn_pitch set value 0.0d
execute unless data storage rhythm_axe:maps.editor panel_temp.title run data modify storage rhythm_axe:maps.editor panel_temp.title set value "{\"text\":\"\"}"
# 复合/列表原样保留（显示时由 utilization/title_comp 走 nbt+interpret 解析；裸纯文本也已兼容），不再解包 .text
execute unless data storage rhythm_axe:maps.editor panel_temp.artist run data modify storage rhythm_axe:maps.editor panel_temp.artist set value ""
execute unless data storage rhythm_axe:maps.editor panel_temp.charter run data modify storage rhythm_axe:maps.editor panel_temp.charter set value ""
execute unless data storage rhythm_axe:maps.editor panel_temp.music run data modify storage rhythm_axe:maps.editor panel_temp.music set value ""
# ★ 2026-10-01：旧版「预览音频」字符串字段已废弃 —— 打开设置面板时丢掉，免得保存时又写回谱面
data remove storage rhythm_axe:maps.editor panel_temp.preview
# 预览起点/时长（刻；缺省 0 / 200，对应「从 0 秒起播 10 秒」）
execute unless data storage rhythm_axe:maps.editor panel_temp.preview_start run data modify storage rhythm_axe:maps.editor panel_temp.preview_start set value 0
execute unless data storage rhythm_axe:maps.editor panel_temp.preview_len run data modify storage rhythm_axe:maps.editor panel_temp.preview_len set value 200
execute unless data storage rhythm_axe:maps.editor panel_temp.teleport run data modify storage rhythm_axe:maps.editor panel_temp.teleport set value 0b
execute unless data storage rhythm_axe:maps.editor panel_temp.player_count run data modify storage rhythm_axe:maps.editor panel_temp.player_count set value 1
execute unless data storage rhythm_axe:maps.editor panel_temp.health run data modify storage rhythm_axe:maps.editor panel_temp.health set value 10
execute unless data storage rhythm_axe:maps.editor panel_temp.end_time run data modify storage rhythm_axe:maps.editor panel_temp.end_time set value -1
execute unless data storage rhythm_axe:maps.editor panel_temp.progress_color run data modify storage rhythm_axe:maps.editor panel_temp.progress_color set value 0
# ★ 2026-10-28：谱面音乐偏移（毫秒，正 = 音乐延后；只有延后没有提前，见《游玩谱面.md》）
execute unless data storage rhythm_axe:maps.editor panel_temp.music_offset run data modify storage rhythm_axe:maps.editor panel_temp.music_offset set value 0
