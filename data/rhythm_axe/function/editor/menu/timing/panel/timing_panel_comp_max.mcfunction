# 把末尾补偿刻数设为上限：本段可用完整刻数 = 下一时间点刻数 − 当前刻数 − 额外刻
scoreboard players set #comp_next editor -1
scoreboard players set #comp_done editor 0
scoreboard players set #comp_ref editor -1
execute store result score #comp_cur editor run data get storage rhythm_axe:maps.editor editing.temp.time
execute unless data storage rhythm_axe:maps.editor editing.is_new run execute store result score #comp_ref editor run data get storage rhythm_axe:maps.editor editing.ref
data modify storage rhythm_axe:prop cursor set from storage rhythm_axe:maps.editor history_cursor
data modify storage rhythm_axe:prop cm_idx set value 0
function rhythm_axe:editor/menu/timing/panel/timing_panel_comp_max_scan
data remove storage rhythm_axe:prop cursor
data remove storage rhythm_axe:prop cm_idx
# 上限 = 下一时间点刻数 − 当前刻数 − 额外刻（没有下一时间点时最大为 0）
scoreboard players set #comp_y editor 0
execute if data storage rhythm_axe:maps.editor editing.temp.remainder_ms if data storage rhythm_axe:maps.editor editing.temp{compensation_ticks:0} run scoreboard players set #comp_y editor 1
execute if data storage rhythm_axe:maps.editor editing.temp.remainder_ms unless data storage rhythm_axe:maps.editor editing.temp{compensation_ticks:0} run execute store result score #comp_y editor run data get storage rhythm_axe:maps.editor editing.temp.extra_tick
scoreboard players set #comp_max editor 0
execute if score #comp_next editor matches 0.. run scoreboard players operation #comp_max editor = #comp_next editor
execute if score #comp_next editor matches 0.. run scoreboard players operation #comp_max editor -= #comp_cur editor
execute if score #comp_next editor matches 0.. run scoreboard players operation #comp_max editor -= #comp_y editor
execute if score #comp_max editor matches ..-1 run scoreboard players set #comp_max editor 0
execute store result storage rhythm_axe:maps.editor editing.temp.compensation_ticks int 1 run scoreboard players get #comp_max editor
function rhythm_axe:editor/menu/timing/panel/timing_panel
