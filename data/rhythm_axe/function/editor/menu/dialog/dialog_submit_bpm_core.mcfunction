#arg: value,anchor,tail,skip
# 先验证全部输入，再一次性修改暂存，留空保留旧值。
data modify storage rhythm_axe:prop timing_input set value {}
$data modify storage rhythm_axe:prop timing_input.value set value [$(value)]
execute if data storage rhythm_axe:prop timing_input.value[1] run return fail
execute if data storage rhythm_axe:prop timing_input.value[0] store success score #input_ok editor store result score #input_n editor run data get storage rhythm_axe:prop timing_input.value[0] 1000
execute if data storage rhythm_axe:prop timing_input.value[0] unless score #input_ok editor matches 1 run return fail
execute if data storage rhythm_axe:prop timing_input.value[0] unless score #input_n editor matches 1..1000000 run return fail
$data modify storage rhythm_axe:prop timing_input.anchor set value [$(anchor)]
execute if data storage rhythm_axe:prop timing_input.anchor[1] run return fail
execute if data storage rhythm_axe:prop timing_input.anchor[0] unless data storage rhythm_axe:prop timing_input{anchor:["clear"]} store success score #input_ok editor store result score #input_n editor run data get storage rhythm_axe:prop timing_input.anchor[0] 1
execute if data storage rhythm_axe:prop timing_input.anchor[0] unless data storage rhythm_axe:prop timing_input{anchor:["clear"]} unless score #input_ok editor matches 1 run return fail
$data modify storage rhythm_axe:prop timing_input.tail set value [$(tail)]
execute if data storage rhythm_axe:prop timing_input.tail[1] run return fail
execute if data storage rhythm_axe:prop timing_input.tail[0] store success score #input_ok editor store result score #input_n editor run data get storage rhythm_axe:prop timing_input.tail[0] 1
execute if data storage rhythm_axe:prop timing_input.tail[0] unless score #input_ok editor matches 1 run return fail
execute if data storage rhythm_axe:prop timing_input.tail[0] unless score #input_n editor matches -2..1000000 run return fail
$data modify storage rhythm_axe:prop timing_input.skip set value [$(skip)]
execute if data storage rhythm_axe:prop timing_input.skip[1] run return fail
execute if data storage rhythm_axe:prop timing_input.skip[0] unless data storage rhythm_axe:prop timing_input{skip:[0]} unless data storage rhythm_axe:prop timing_input{skip:[1]} run return fail

execute if data storage rhythm_axe:prop timing_input.value[0] run data modify storage rhythm_axe:maps.editor editing.temp.bpm set from storage rhythm_axe:prop timing_input.value[0]
execute if data storage rhythm_axe:prop timing_input.anchor[0] unless data storage rhythm_axe:prop timing_input{anchor:["clear"]} run data modify storage rhythm_axe:maps.editor editing.temp.music_time set from storage rhythm_axe:prop timing_input.anchor[0]
execute if data storage rhythm_axe:prop timing_input{anchor:["clear"]} run data remove storage rhythm_axe:maps.editor editing.temp.music_time
execute if data storage rhythm_axe:prop timing_input.skip[0] store result storage rhythm_axe:maps.editor editing.temp.skip_bar byte 1 run data get storage rhythm_axe:prop timing_input.skip[0]
execute if data storage rhythm_axe:prop timing_input.tail[0] store result storage rhythm_axe:maps.editor editing.temp.compensation int 1 run data get storage rhythm_axe:prop timing_input.tail[0]
data remove storage rhythm_axe:prop timing_input
scoreboard players set #dlg_ok editor 1
data modify storage rhythm_axe:maps.editor feedback set value "节拍设置已暂存，确认后生效"
data modify storage rhythm_axe:maps.editor no_undo set value 1b
function rhythm_axe:editor/menu/timing/panel/timing_panel
