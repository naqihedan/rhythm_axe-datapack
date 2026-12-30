# 页码钳制：timing_page 超出范围时设为最后一页（timing_pages-1）
scoreboard players operation #timing_page editor = #timing_pages editor
scoreboard players remove #timing_page editor 1
execute store result storage rhythm_axe:maps.editor timing_page int 1 run scoreboard players get #timing_page editor
