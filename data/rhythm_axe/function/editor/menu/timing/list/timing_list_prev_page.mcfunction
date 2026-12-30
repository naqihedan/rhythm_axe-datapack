# 时间点列表上一页（page-1，下限 0 后重开）
execute store result score #timing_page editor run data get storage rhythm_axe:maps.editor timing_page
scoreboard players remove #timing_page editor 1
execute if score #timing_page editor matches ..0 run scoreboard players set #timing_page editor 0
execute store result storage rhythm_axe:maps.editor timing_page int 1 run scoreboard players get #timing_page editor
function rhythm_axe:editor/menu/timing/list/timing_list_open
