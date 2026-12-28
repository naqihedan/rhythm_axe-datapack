# 从 stops 读取 2 至 5 个颜色及位置。ordered 用于编辑，sorted 包含渲染用的 RGB。
data remove storage rhythm_axe:gradient error
data modify storage rhythm_axe:gradient ordered set value []
data modify storage rhythm_axe:gradient sorted set value []
data modify storage rhythm_axe:gradient pending set value []
data modify storage rhythm_axe:gradient colors set value []
execute unless data storage rhythm_axe:gradient stops[1] run return run function rhythm_axe:utilization/gradient/count_error
execute if data storage rhythm_axe:gradient stops[5] run return run function rhythm_axe:utilization/gradient/count_error
data modify storage rhythm_axe:gradient remaining set from storage rhythm_axe:gradient stops
scoreboard players set #grad_node editor 0
scoreboard players set #grad_base editor 16
scoreboard players set #grad_two editor 2
data modify storage rhythm_axe:gradient hex_digits set value ["0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F"]
function rhythm_axe:utilization/gradient/read_stop
execute if data storage rhythm_axe:gradient error run return fail
function rhythm_axe:utilization/gradient/sort_next
return 1
