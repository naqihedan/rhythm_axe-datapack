# 三位简写的每个十六进制数字复制一次。
data remove storage rhythm_axe:gradient digit
data modify storage rhythm_axe:gradient digit set string storage rhythm_axe:gradient hex 0 1
execute if data storage rhythm_axe:gradient {digit:"#"} run data modify storage rhythm_axe:gradient hex set string storage rhythm_axe:gradient hex 1
execute store result score #grad_hexlen editor run data get storage rhythm_axe:gradient hex
execute unless score #grad_hexlen editor matches 3 unless score #grad_hexlen editor matches 6 run return fail
execute unless function rhythm_axe:utilization/gradient/read_channel run return fail
scoreboard players operation #grad_r editor = #grad_channel editor
execute unless function rhythm_axe:utilization/gradient/read_channel run return fail
scoreboard players operation #grad_g editor = #grad_channel editor
execute unless function rhythm_axe:utilization/gradient/read_channel run return fail
scoreboard players operation #grad_b editor = #grad_channel editor
return 1
