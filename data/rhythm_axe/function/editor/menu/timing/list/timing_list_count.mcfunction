#arg:cursor
# 时间点总数 → #timing_total（先清零：timing_points 缺失时 data get 失败不会留下上一次的旧值）
scoreboard players set #timing_total editor 0
$execute store result score #timing_total editor run data get storage rhythm_axe:maps.editor history[$(cursor)].timing_points
