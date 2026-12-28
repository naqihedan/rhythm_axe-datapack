data modify storage rhythm_axe:gradient char.text set from storage rhythm_axe:gradient letters[0]
function rhythm_axe:utilization/gradient/sample
data modify storage rhythm_axe:gradient result.extra append from storage rhythm_axe:gradient char
data remove storage rhythm_axe:gradient letters[0]
scoreboard players add #grad_point editor 100
execute if data storage rhythm_axe:gradient letters[0] run function rhythm_axe:utilization/gradient/render_next
