# ctx.key 指向玩家。只读正式谱面与历史最高分，缓存不参与计算。
data modify storage rhythm_axe:rating_tmp table set value {best:[],count:0}
data modify storage rhythm_axe:rating_tmp maps set value []
data modify storage rhythm_axe:rating_tmp maps set from storage rhythm_axe:maps index
scoreboard players set #sum rating 0
execute if data storage rhythm_axe:rating_tmp maps[0] run function rhythm_axe:rating/scan
execute store result score #n rating run data get storage rhythm_axe:rating_tmp table.best
execute store result storage rhythm_axe:rating_tmp table.count int 1 run scoreboard players get #n rating
scoreboard players operation #r rating = #sum rating
execute if score #n rating matches 1.. run scoreboard players operation #r rating /= #n rating
function rhythm_axe:rating/format {field:"table.total"}
execute store result storage rhythm_axe:rating_tmp table.cents int 1 run scoreboard players get #cents rating
execute if score #n rating matches 1.. run data modify storage rhythm_axe:rating_tmp table.best[0].rank set value 1
execute if score #n rating matches 2.. run data modify storage rhythm_axe:rating_tmp table.best[1].rank set value 2
execute if score #n rating matches 3.. run data modify storage rhythm_axe:rating_tmp table.best[2].rank set value 3
execute if score #n rating matches 4.. run data modify storage rhythm_axe:rating_tmp table.best[3].rank set value 4
execute if score #n rating matches 5.. run data modify storage rhythm_axe:rating_tmp table.best[4].rank set value 5
execute if score #n rating matches 6.. run data modify storage rhythm_axe:rating_tmp table.best[5].rank set value 6
execute if score #n rating matches 7.. run data modify storage rhythm_axe:rating_tmp table.best[6].rank set value 7
execute if score #n rating matches 8.. run data modify storage rhythm_axe:rating_tmp table.best[7].rank set value 8
execute if score #n rating matches 9.. run data modify storage rhythm_axe:rating_tmp table.best[8].rank set value 9
execute if score #n rating matches 10.. run data modify storage rhythm_axe:rating_tmp table.best[9].rank set value 10
function rhythm_axe:rating/cache with storage rhythm_axe:rating_tmp ctx
