scoreboard players set #d rating 0
execute if data storage rhythm_axe:maps.editor panel_temp.rating_constant store result score #d rating run data get storage rhythm_axe:maps.editor panel_temp.rating_constant
execute if score #click_value editor matches 11521 run scoreboard players remove #d rating 10
execute if score #click_value editor matches 11522 run scoreboard players remove #d rating 1
execute if score #click_value editor matches 11523 run scoreboard players add #d rating 1
execute if score #click_value editor matches 11524 run scoreboard players add #d rating 10
execute if score #d rating matches ..0 run scoreboard players set #d rating 1
execute if score #d rating matches 1000.. run scoreboard players set #d rating 999
execute store result storage rhythm_axe:maps.editor panel_temp.rating_constant int 1 run scoreboard players get #d rating
execute if score #click_value editor matches 11526 run data remove storage rhythm_axe:maps.editor panel_temp.rating_constant
function rhythm_axe:editor/menu/map/panel/map_panel_refresh
