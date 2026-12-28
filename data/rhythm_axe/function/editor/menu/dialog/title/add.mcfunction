execute if data storage rhythm_axe:title_editor draft.stops[4] run return run function rhythm_axe:editor/menu/dialog/title/show_gradient
execute unless function rhythm_axe:editor/menu/dialog/title/prepare run return run function rhythm_axe:editor/menu/dialog/title/show_gradient
# 在最大的节点间隔取中点。间距都只有 1% 时，没有可插入的整数位置。
data modify storage rhythm_axe:title_editor interval set from storage rhythm_axe:title_editor draft.stops
scoreboard players set #title_gap editor 1
function rhythm_axe:editor/menu/dialog/title/find_gap
execute if score #title_gap editor matches 1 run data modify storage rhythm_axe:title_editor draft.error set value {text:"相邻节点间隔太小，请先拉开位置再添加。",color:"red"}
execute if score #title_gap editor matches 1 run return run function rhythm_axe:editor/menu/dialog/title/show_gradient
scoreboard players set #grad_span editor 1
function rhythm_axe:utilization/gradient/start_sampling
function rhythm_axe:utilization/gradient/sample
data modify storage rhythm_axe:title_editor draft.stops append value {color:"",position:0}
data modify storage rhythm_axe:title_editor draft.stops[-1].color set from storage rhythm_axe:gradient char.color
execute store result storage rhythm_axe:title_editor draft.stops[-1].position int 1 run scoreboard players get #grad_point editor
function rhythm_axe:editor/menu/dialog/title/prepare
function rhythm_axe:editor/menu/dialog/title/show_gradient
