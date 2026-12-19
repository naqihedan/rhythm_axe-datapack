#arg:value
execute unless data storage rhythm_axe:maps.editor {active:1b,current_panel:2} run return fail
execute unless data storage rhythm_axe:maps.editor panel_temp run return fail
scoreboard players set #valid rating 0
$data modify storage rhythm_axe:rating_tmp input set value "$(value)"
$function rhythm_axe:rating/parse {value:"$(value)"}
execute unless score #valid rating matches 1 run return run tellraw @s {"text":"请输入 0.1～99.9 的整数或一位小数，例如 5.5","color":"red"}
execute store result storage rhythm_axe:maps.editor panel_temp.rating_constant int 1 run scoreboard players get #d rating
function rhythm_axe:editor/menu/map/panel/map_panel_refresh
