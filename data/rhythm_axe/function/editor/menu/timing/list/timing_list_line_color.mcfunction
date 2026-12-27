#arg:cursor,index,prev
# 列表行颜色：当前与前一时间点 bpm 不同 → 红；相同再比较 tps
# 多取一位后四舍五入，避免浮点尾差把 260 显示成 259.999。
$execute store result score #temp_cursor editor run data get storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)].bpm 10000
scoreboard players add #temp_cursor editor 5
scoreboard players operation #temp_cursor editor /= 10 const
# 多取一位后四舍五入，避免浮点尾差把 260 显示成 259.999。
$execute store result score #temp_playhead editor run data get storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(prev)].bpm 10000
scoreboard players add #temp_playhead editor 5
scoreboard players operation #temp_playhead editor /= 10 const
execute unless score #temp_cursor editor = #temp_playhead editor run data modify storage rhythm_axe:prop is_red set value 1b
execute if score #temp_cursor editor = #temp_playhead editor run function rhythm_axe:editor/menu/timing/list/timing_list_line_color_tps with storage rhythm_axe:prop
