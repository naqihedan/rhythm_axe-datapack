# 时间点列表下一页（page+1 后重开，越界由列表打开时钳制）
execute store result score #timing_page editor run data get storage rhythm_axe:maps.editor timing_page
scoreboard players add #timing_page editor 1
execute store result storage rhythm_axe:maps.editor timing_page int 1 run scoreboard players get #timing_page editor
function rhythm_axe:editor/menu/timing/list/timing_list_open
