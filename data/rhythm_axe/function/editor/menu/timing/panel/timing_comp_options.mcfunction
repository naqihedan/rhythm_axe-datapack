# -2 自动，-1 均摊，0 单刻，正数为自定义补偿刻数。负数只参与判断。
scoreboard players set #comp editor -2
execute if data storage rhythm_axe:maps.editor editing.temp.compensation store result score #comp editor run data get storage rhythm_axe:maps.editor editing.temp.compensation
data modify storage rhythm_axe:prop timing_colors set value {auto:"white",even:"white",single:"white"}
execute if score #comp editor matches -2 run data modify storage rhythm_axe:prop timing_colors.auto set value "green"
execute if score #comp editor matches -1 run data modify storage rhythm_axe:prop timing_colors.even set value "green"
execute if score #comp editor matches 0 run data modify storage rhythm_axe:prop timing_colors.single set value "green"
function rhythm_axe:editor/menu/timing/panel/timing_comp_row with storage rhythm_axe:prop timing_colors
data remove storage rhythm_axe:prop timing_colors
