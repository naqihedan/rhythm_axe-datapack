#arg:delta
# 时间点面板末尾补偿刻数加减（只改暂存 editing.temp；下界 0）
scoreboard players set #v editor 4
execute if data storage rhythm_axe:maps.editor editing.temp.compensation run execute store result score #v editor run data get storage rhythm_axe:maps.editor editing.temp.compensation
execute if score #v editor matches ..-1 run scoreboard players set #v editor 4
scoreboard players set #d editor 0
$scoreboard players set #d editor $(delta)
scoreboard players operation #v editor += #d editor
execute if score #v editor matches ..-1 run scoreboard players set #v editor 0
execute store result storage rhythm_axe:maps.editor editing.temp.compensation int 1 run scoreboard players get #v editor
data remove storage rhythm_axe:prop delta
function rhythm_axe:editor/menu/timing/panel/timing_panel
