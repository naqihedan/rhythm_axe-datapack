#arg:cursor,index
# 扫描叶子（宏）：跳过正在编辑的 ref，找到第一个 time > 当前刻的时间点即记录并结束
$execute unless score #comp_i editor = #comp_ref editor unless data storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)] run scoreboard players set #comp_done editor 1
$execute unless score #comp_i editor = #comp_ref editor if data storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)] run execute store result score #comp_t editor run data get storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)].time
$execute unless score #comp_i editor = #comp_ref editor if data storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)] if score #comp_t editor > #comp_cur editor run scoreboard players operation #comp_next editor = #comp_t editor
$execute unless score #comp_i editor = #comp_ref editor if data storage rhythm_axe:maps.editor history[$(cursor)].timing_points[$(index)] if score #comp_t editor > #comp_cur editor run scoreboard players set #comp_done editor 1
