# 使用 prepare 的 sorted 和当前 text，输出字面文本组件 result。
data remove storage rhythm_axe:gradient error
execute store result score #grad_length editor run data get storage rhythm_axe:gradient text
execute unless score #grad_length editor matches 1..128 run return run function rhythm_axe:utilization/gradient/text_error
data modify storage rhythm_axe:gradient tail set from storage rhythm_axe:gradient text
data modify storage rhythm_axe:gradient letters set value []
execute unless data storage rhythm_axe:gradient surrogates run function rhythm_axe:utilization/gradient/surrogates
scoreboard players set #grad_visible editor 0
function rhythm_axe:utilization/gradient/split
execute if data storage rhythm_axe:gradient error run return fail
execute unless score #grad_visible editor matches 1.. run return run function rhythm_axe:utilization/gradient/text_error
data modify storage rhythm_axe:gradient result set value {text:"",extra:[]}
execute store result score #grad_span editor run data get storage rhythm_axe:gradient letters
scoreboard players remove #grad_span editor 1
scoreboard players set #grad_point editor 0
execute if score #grad_span editor matches 0 run scoreboard players set #grad_point editor 50
execute if score #grad_span editor matches 0 run scoreboard players set #grad_span editor 1
function rhythm_axe:utilization/gradient/start_sampling
function rhythm_axe:utilization/gradient/render_next
return 1
