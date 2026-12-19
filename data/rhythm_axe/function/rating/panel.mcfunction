function rhythm_axe:editor/menu/clear_lines
tag @s remove maplist_view
tag @s remove lb_view
function rhythm_axe:rating/self
function rhythm_axe:rating/header with storage rhythm_axe:rating_tmp table
data modify storage rhythm_axe:rating_tmp rows set from storage rhythm_axe:rating_tmp table.best
execute if data storage rhythm_axe:rating_tmp rows[0] run function rhythm_axe:rating/rows
execute if score #n rating matches 0 run tellraw @s {"text":"还没有上榜成绩，完成一张已定级谱面即可尝试上榜。","color":"gray"}
tellraw @s ["",{"text":"【Rating 排行榜】","color":"gold","click_event":{"action":"run_command","command":"/trigger menu_click set 11909"}},"  ",{"text":"【返回选曲】","color":"green","click_event":{"action":"run_command","command":"/trigger menu_click set 11908"}}]
