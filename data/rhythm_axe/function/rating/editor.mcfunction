scoreboard players set #d rating 0
execute if data storage rhythm_axe:maps.editor panel_temp.rating_constant store result score #d rating run data get storage rhythm_axe:maps.editor panel_temp.rating_constant
function rhythm_axe:rating/constant
execute if score #d rating matches 0 run data modify storage rhythm_axe:rating_tmp constant set value "未定级"
data modify storage rhythm_axe:rating_tmp render.constant set from storage rhythm_axe:rating_tmp constant
function rhythm_axe:editor/menu/map/panel/map_rating_line with storage rhythm_axe:rating_tmp render
