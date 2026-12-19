# 从谱面成绩索引收集玩家，跨谱面去重。清空已删除的孤儿缓存。
data remove storage rhythm_axe:rating dirty
scoreboard players reset * rating_ready
data modify storage rhythm_axe:rating players set value {}
data modify storage rhythm_axe:rating_tmp sources set value []
data modify storage rhythm_axe:rating_tmp sources set from storage rhythm_axe:maps index
execute if data storage rhythm_axe:rating_tmp sources[0] run function rhythm_axe:rating/sources
execute as @a run function rhythm_axe:rating/self
