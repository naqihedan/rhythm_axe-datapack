execute if score #grad_point editor > #grad_right editor if data storage rhythm_axe:gradient segments[2] run return run function rhythm_axe:utilization/gradient/advance
scoreboard players operation #grad_offset editor = #grad_point editor
scoreboard players operation #grad_offset editor > #grad_left editor
scoreboard players operation #grad_offset editor < #grad_right editor
scoreboard players operation #grad_offset editor -= #grad_left editor
scoreboard players operation #grad_r editor = #grad_left_r editor
scoreboard players operation #grad_r editor *= #grad_width editor
scoreboard players operation #grad_weighted editor = #grad_diff_r editor
scoreboard players operation #grad_weighted editor *= #grad_offset editor
scoreboard players operation #grad_r editor += #grad_weighted editor
scoreboard players operation #grad_r editor += #grad_round editor
scoreboard players operation #grad_r editor /= #grad_width editor
scoreboard players operation #grad_g editor = #grad_left_g editor
scoreboard players operation #grad_g editor *= #grad_width editor
scoreboard players operation #grad_weighted editor = #grad_diff_g editor
scoreboard players operation #grad_weighted editor *= #grad_offset editor
scoreboard players operation #grad_g editor += #grad_weighted editor
scoreboard players operation #grad_g editor += #grad_round editor
scoreboard players operation #grad_g editor /= #grad_width editor
scoreboard players operation #grad_b editor = #grad_left_b editor
scoreboard players operation #grad_b editor *= #grad_width editor
scoreboard players operation #grad_weighted editor = #grad_diff_b editor
scoreboard players operation #grad_weighted editor *= #grad_offset editor
scoreboard players operation #grad_b editor += #grad_weighted editor
scoreboard players operation #grad_b editor += #grad_round editor
scoreboard players operation #grad_b editor /= #grad_width editor
function rhythm_axe:utilization/gradient/write_hex
