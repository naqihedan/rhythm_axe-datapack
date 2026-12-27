# 修改暂存。确认前不挪动任何谱面内容。
scoreboard players set #extra editor 1
execute if data storage rhythm_axe:maps.editor editing.temp{extra_tick:1} run scoreboard players set #extra editor 0
execute if score #extra editor matches 0 if data storage rhythm_axe:maps.editor editing.temp{compensation_ticks:0} run data modify storage rhythm_axe:maps.editor editing.temp.compensation_ticks set value 1
execute store result storage rhythm_axe:maps.editor editing.temp.extra_tick int 1 run scoreboard players get #extra editor
function rhythm_axe:editor/menu/timing/panel/timing_panel
