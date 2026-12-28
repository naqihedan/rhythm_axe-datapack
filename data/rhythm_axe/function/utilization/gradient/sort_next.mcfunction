# 逐次挑出位置最小的节点，同时维持 ordered 和 sorted 的对应关系。
scoreboard players set #grad_min editor 101
scoreboard players set #grad_scan editor 0
data modify storage rhythm_axe:gradient scan set from storage rhythm_axe:gradient colors
function rhythm_axe:utilization/gradient/find_min
function rhythm_axe:utilization/gradient/take_min with storage rhythm_axe:gradient args
execute if data storage rhythm_axe:gradient colors[0] run function rhythm_axe:utilization/gradient/sort_next
