# RGB 数值转为文本组件接受的 #RRGGBB。
scoreboard players operation #grad_hi editor = #grad_r editor
scoreboard players operation #grad_hi editor /= #grad_base editor
scoreboard players operation #grad_lo editor = #grad_r editor
scoreboard players operation #grad_lo editor %= #grad_base editor
execute store result storage rhythm_axe:gradient hex_args.rh int 1 run scoreboard players get #grad_hi editor
execute store result storage rhythm_axe:gradient hex_args.rl int 1 run scoreboard players get #grad_lo editor
scoreboard players operation #grad_hi editor = #grad_g editor
scoreboard players operation #grad_hi editor /= #grad_base editor
scoreboard players operation #grad_lo editor = #grad_g editor
scoreboard players operation #grad_lo editor %= #grad_base editor
execute store result storage rhythm_axe:gradient hex_args.gh int 1 run scoreboard players get #grad_hi editor
execute store result storage rhythm_axe:gradient hex_args.gl int 1 run scoreboard players get #grad_lo editor
scoreboard players operation #grad_hi editor = #grad_b editor
scoreboard players operation #grad_hi editor /= #grad_base editor
scoreboard players operation #grad_lo editor = #grad_b editor
scoreboard players operation #grad_lo editor %= #grad_base editor
execute store result storage rhythm_axe:gradient hex_args.bh int 1 run scoreboard players get #grad_hi editor
execute store result storage rhythm_axe:gradient hex_args.bl int 1 run scoreboard players get #grad_lo editor
function rhythm_axe:utilization/gradient/hex_digits with storage rhythm_axe:gradient hex_args
function rhythm_axe:utilization/gradient/hex_color with storage rhythm_axe:gradient hex_args
