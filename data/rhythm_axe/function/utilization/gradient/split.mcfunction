# 按 Unicode 码点着色。一个代理对放在同一个组件中，避免拆坏表情等字符。
data modify storage rhythm_axe:gradient letter set string storage rhythm_axe:gradient tail 0 1
execute if data storage rhythm_axe:gradient {letter:"\n"} run return run function rhythm_axe:utilization/gradient/line_error
execute if data storage rhythm_axe:gradient {letter:"\r"} run return run function rhythm_axe:utilization/gradient/line_error
scoreboard players set #grad_units editor 1
execute store result score #grad_length editor run data get storage rhythm_axe:gradient tail
execute if score #grad_length editor matches 2.. unless data storage rhythm_axe:gradient {letter:'"'} unless data storage rhythm_axe:gradient {letter:"\\"} run function rhythm_axe:utilization/gradient/is_surrogate with storage rhythm_axe:gradient
execute if score #grad_units editor matches 2 run data modify storage rhythm_axe:gradient letter set string storage rhythm_axe:gradient tail 0 2
data modify storage rhythm_axe:gradient letters append from storage rhythm_axe:gradient letter
execute unless data storage rhythm_axe:gradient {letter:" "} unless data storage rhythm_axe:gradient {letter:"　"} run scoreboard players add #grad_visible editor 1
execute if score #grad_units editor matches 1 run data modify storage rhythm_axe:gradient tail set string storage rhythm_axe:gradient tail 1
execute if score #grad_units editor matches 2 run data modify storage rhythm_axe:gradient tail set string storage rhythm_axe:gradient tail 2
execute unless data storage rhythm_axe:gradient {tail:""} run function rhythm_axe:utilization/gradient/split
