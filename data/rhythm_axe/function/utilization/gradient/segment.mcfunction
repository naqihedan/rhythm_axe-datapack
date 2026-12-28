execute store result score #grad_left editor run data get storage rhythm_axe:gradient segments[0].position
execute store result score #grad_right editor run data get storage rhythm_axe:gradient segments[1].position
scoreboard players operation #grad_left editor *= #grad_span editor
scoreboard players operation #grad_right editor *= #grad_span editor
scoreboard players operation #grad_width editor = #grad_right editor
scoreboard players operation #grad_width editor -= #grad_left editor
scoreboard players operation #grad_round editor = #grad_width editor
scoreboard players operation #grad_round editor /= #grad_two editor
execute store result score #grad_left_r editor run data get storage rhythm_axe:gradient segments[0].rgb.r
execute store result score #grad_diff_r editor run data get storage rhythm_axe:gradient segments[1].rgb.r
scoreboard players operation #grad_diff_r editor -= #grad_left_r editor
execute store result score #grad_left_g editor run data get storage rhythm_axe:gradient segments[0].rgb.g
execute store result score #grad_diff_g editor run data get storage rhythm_axe:gradient segments[1].rgb.g
scoreboard players operation #grad_diff_g editor -= #grad_left_g editor
execute store result score #grad_left_b editor run data get storage rhythm_axe:gradient segments[0].rgb.b
execute store result score #grad_diff_b editor run data get storage rhythm_axe:gradient segments[1].rgb.b
scoreboard players operation #grad_diff_b editor -= #grad_left_b editor
