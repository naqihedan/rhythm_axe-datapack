#arg:delta
# 时间点面板 BPM 加减（只改暂存 editing.temp；delta 单位 = 0.001 BPM）
# 多取一位后四舍五入，避免浮点尾差把 260 显示成 259.999。
execute store result score #v editor run data get storage rhythm_axe:maps.editor editing.temp.bpm 10000
scoreboard players add #v editor 5
scoreboard players operation #v editor /= 10 const
scoreboard players set #d editor 0
$scoreboard players set #d editor $(delta)
scoreboard players operation #v editor += #d editor
execute if score #v editor matches ..1000 run scoreboard players set #v editor 1000
execute store result storage rhythm_axe:maps.editor editing.temp.bpm double 0.001 run scoreboard players get #v editor
data remove storage rhythm_axe:prop delta
function rhythm_axe:editor/menu/timing/panel/timing_panel
