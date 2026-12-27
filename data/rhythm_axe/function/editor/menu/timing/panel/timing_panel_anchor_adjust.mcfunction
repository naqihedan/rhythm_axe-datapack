#arg:delta
# 时间点面板余数加减（只改暂存 editing.temp；delta 单位 = 0.001 毫秒）
scoreboard players set #v editor 0
execute if data storage rhythm_axe:maps.editor editing.temp.remainder_ms run execute store result score #v editor run data get storage rhythm_axe:maps.editor editing.temp.remainder_ms 1000
scoreboard players set #d editor 0
$scoreboard players set #d editor $(delta)
scoreboard players operation #v editor += #d editor
execute if score #v editor matches ..0 run scoreboard players set #v editor 0
execute if score #v editor matches 1..1000 if score #d editor matches 1.. run scoreboard players set #v editor 1001
execute if score #v editor matches 1..1000 run scoreboard players set #v editor 0
execute store result storage rhythm_axe:maps.editor editing.temp.remainder_ms double 0.001 run scoreboard players get #v editor
data remove storage rhythm_axe:prop delta
function rhythm_axe:editor/menu/timing/panel/timing_panel
