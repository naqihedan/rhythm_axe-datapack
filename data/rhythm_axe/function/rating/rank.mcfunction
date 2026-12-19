#arg:id
scoreboard players set #rank rating 0
$execute if data storage rhythm_axe:rating_tmp table.best[{id:"$(id)"}] store result score #rank rating run data get storage rhythm_axe:rating_tmp table.best[{id:"$(id)"}].rank
data modify storage rhythm_axe:rating_tmp info.rank set value "未上榜"
execute if score #rank rating matches 1.. store result storage rhythm_axe:rating_tmp info.rank int 1 run scoreboard players get #rank rating
