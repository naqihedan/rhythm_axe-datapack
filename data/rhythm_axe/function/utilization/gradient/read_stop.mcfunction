scoreboard players add #grad_node editor 1
execute store result storage rhythm_axe:gradient args.node int 1 run scoreboard players get #grad_node editor
data modify storage rhythm_axe:gradient stop set from storage rhythm_axe:gradient remaining[0]
data modify storage rhythm_axe:gradient hex set from storage rhythm_axe:gradient stop.color
execute unless function rhythm_axe:utilization/gradient/read_hex run return run function rhythm_axe:utilization/gradient/color_error with storage rhythm_axe:gradient args
execute store result score #grad_position editor run data get storage rhythm_axe:gradient stop.position
execute unless score #grad_position editor matches 0..100 run return run function rhythm_axe:utilization/gradient/position_error with storage rhythm_axe:gradient args
execute store result storage rhythm_axe:gradient stop.position int 1 run scoreboard players get #grad_position editor
data modify storage rhythm_axe:gradient args.position set from storage rhythm_axe:gradient stop.position
execute store success score #grad_unique editor run function rhythm_axe:utilization/gradient/unique_position with storage rhythm_axe:gradient args
execute unless score #grad_unique editor matches 1 run return run function rhythm_axe:utilization/gradient/position_error with storage rhythm_axe:gradient args
function rhythm_axe:utilization/gradient/write_hex
data modify storage rhythm_axe:gradient stop.color set from storage rhythm_axe:gradient char.color
data modify storage rhythm_axe:gradient pending append from storage rhythm_axe:gradient stop
execute store result storage rhythm_axe:gradient stop.rgb.r int 1 run scoreboard players get #grad_r editor
execute store result storage rhythm_axe:gradient stop.rgb.g int 1 run scoreboard players get #grad_g editor
execute store result storage rhythm_axe:gradient stop.rgb.b int 1 run scoreboard players get #grad_b editor
data modify storage rhythm_axe:gradient colors append from storage rhythm_axe:gradient stop
data remove storage rhythm_axe:gradient remaining[0]
execute if data storage rhythm_axe:gradient remaining[0] run function rhythm_axe:utilization/gradient/read_stop
