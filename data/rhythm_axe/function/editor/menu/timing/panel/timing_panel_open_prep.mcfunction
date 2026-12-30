# 从点击值解析时间点行号（点击值 = (1000+页内行序)×100 + 3，编辑列）并打开设置面板
# 绝对下标 = timing_page×17 + 页内行序（页码不进值）
scoreboard players operation #temp editor = #click_value editor
scoreboard players operation #temp editor /= 100 const
scoreboard players remove #temp editor 1000
scoreboard players set #temp_cursor editor 0
execute store result score #temp_cursor editor run data get storage rhythm_axe:maps.editor timing_page
scoreboard players set #temp_playhead editor 17
scoreboard players operation #temp_cursor editor *= #temp_playhead editor
scoreboard players operation #temp editor += #temp_cursor editor
data modify storage rhythm_axe:prop cursor set from storage rhythm_axe:maps.editor history_cursor
execute store result storage rhythm_axe:prop index int 1 run scoreboard players get #temp editor
function rhythm_axe:editor/menu/timing/panel/timing_panel_open with storage rhythm_axe:prop
data remove storage rhythm_axe:prop cursor
data remove storage rhythm_axe:prop index
