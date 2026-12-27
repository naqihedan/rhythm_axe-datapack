# 扫描驱动器（普通函数）：按 list 顺序找第一个 time > 当前刻的时间点
execute if score #comp_done editor matches 1 run return 0
execute store result score #comp_i editor run data get storage rhythm_axe:prop cm_idx
function rhythm_axe:editor/menu/timing/panel/timing_panel_comp_max_leaf with storage rhythm_axe:prop
execute if score #comp_done editor matches 1 run return 0
scoreboard players add #comp_i editor 1
execute store result storage rhythm_axe:prop cm_idx int 1 run scoreboard players get #comp_i editor
function rhythm_axe:editor/menu/timing/panel/timing_panel_comp_max_scan
