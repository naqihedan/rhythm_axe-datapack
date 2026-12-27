#arg:cursor,index
# 粘贴时间点信息到该时间点（保留原 time，其余字段用剪贴板；一次历史快照）
execute unless data storage rhythm_axe:maps.editor timing_clip run tellraw @s [{"text":"[编辑器] 剪贴板为空，先复制一个时间点","color":"red"}]
execute unless data storage rhythm_axe:maps.editor timing_clip run return fail
$execute store result score #new_time editor run data get storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)].time
function rhythm_axe:editor/file/begin
data modify storage rhythm_axe:maps.editor op_label set value "修改时间点"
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
$data modify storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)] merge from storage rhythm_axe:prop timing_settings
$execute store result storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)].time int 1 run scoreboard players get #new_time editor
data modify storage rhythm_axe:maps.editor timing_dirty set value 1b
function rhythm_axe:editor/file/commit
execute unless score #anchor_ok editor matches 1 run return fail
# ★ 时间点改动不重建音符（2026-10-02）：只同步 #ed_scale
function rhythm_axe:editor/judge/scale_sync
data modify storage rhythm_axe:maps.editor feedback set value "已粘贴时间点信息"
# ★ 2026-09-12：列表渲染推迟到下一 tick（列表渲染是 O(谱长) 两遍遍历，与主操作分开跑）
schedule function rhythm_axe:editor/menu/timing/list/timing_list_open_next 1t
