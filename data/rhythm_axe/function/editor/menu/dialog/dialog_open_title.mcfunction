# 现有谱面设置入口（10001）。每次打开都从 panel_temp 建立独立草稿。
execute unless entity @s[tag=editor_active] run return fail
execute unless data storage rhythm_axe:maps.editor {current_panel:2} run return fail
execute unless data storage rhythm_axe:maps.editor panel_temp.title run tellraw @s [{"text":"[编辑器] ","color":"gold"},{"text":"面板暂存副本缺少标题字段——请重新打开【谱面设置】面板后再试","color":"red"}]
execute unless data storage rhythm_axe:maps.editor panel_temp.title run return fail
data modify storage rhythm_axe:title_editor draft set value {text:"",stops:[{color:"#F6E5FF",position:0},{color:"#FB5656",position:65},{color:"#FF52F9",position:100}]}
data modify storage rhythm_axe:title_editor draft.owner set from entity @s UUID
scoreboard players add #title_session editor 1
execute store result storage rhythm_axe:title_editor draft.session int 1 run scoreboard players get #title_session editor
execute if data storage rhythm_axe:maps.editor panel_temp.title_gradient.text if data storage rhythm_axe:maps.editor panel_temp.title_gradient.stops[1] unless data storage rhythm_axe:maps.editor panel_temp.title_gradient.stops[5] run return run function rhythm_axe:editor/menu/dialog/title/open_saved
data modify storage rhythm_axe:title_editor draft.text set string storage rhythm_axe:maps.editor panel_temp.title
execute store result score #title_len editor run data get storage rhythm_axe:title_editor draft.text
execute if score #title_len editor matches 129.. run data modify storage rhythm_axe:title_editor draft.text set value ""
function rhythm_axe:editor/menu/dialog/title/show_plain
