execute store result score #grad_position editor run data get storage rhythm_axe:gradient scan[0].position
execute if score #grad_position editor < #grad_min editor run execute store result storage rhythm_axe:gradient args.min_index int 1 run scoreboard players get #grad_scan editor
execute if score #grad_position editor < #grad_min editor run scoreboard players operation #grad_min editor = #grad_position editor
scoreboard players add #grad_scan editor 1
data remove storage rhythm_axe:gradient scan[0]
execute if data storage rhythm_axe:gradient scan[0] run function rhythm_axe:utilization/gradient/find_min
