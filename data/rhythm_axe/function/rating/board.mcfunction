tag @s remove maplist_view
tag @s remove lb_view
function rhythm_axe:editor/menu/clear_lines
tellraw @s ["",{"text":"============ ","color":"dark_gray"},{"text":"Rating 排行榜","color":"gold","bold":true},{"text":" ============","color":"dark_gray"}]
# 与重建共用成绩索引遍历，按 UUID 去重，读取包括离线玩家在内的个人缓存。
data modify storage rhythm_axe:rating_tmp board set value {seen:{},top:[]}
data modify storage rhythm_axe:rating_tmp sources set value []
data modify storage rhythm_axe:rating_tmp sources set from storage rhythm_axe:maps index
execute if data storage rhythm_axe:rating_tmp sources[0] run function rhythm_axe:rating/sources
scoreboard players set #place rating 0
execute unless data storage rhythm_axe:rating_tmp board.top[0] run tellraw @s {"text":"暂无有效 Rating 成绩","color":"gray"}
execute if data storage rhythm_axe:rating_tmp board.top[0] run function rhythm_axe:rating/board_rows
data remove storage rhythm_axe:rating_tmp board
tellraw @s ["",{"text":"【我的 Rating】","color":"aqua","click_event":{"action":"run_command","command":"/trigger menu_click set 11907"}},"  ",{"text":"【返回选曲】","color":"green","click_event":{"action":"run_command","command":"/trigger menu_click set 11908"}}]
