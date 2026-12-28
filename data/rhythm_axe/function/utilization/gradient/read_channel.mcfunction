execute unless function rhythm_axe:utilization/gradient/read_digit run return fail
scoreboard players operation #grad_channel editor = #grad_digit editor
scoreboard players operation #grad_channel editor *= #grad_base editor
execute if score #grad_hexlen editor matches 6 unless function rhythm_axe:utilization/gradient/read_digit run return fail
scoreboard players operation #grad_channel editor += #grad_digit editor
return 1
