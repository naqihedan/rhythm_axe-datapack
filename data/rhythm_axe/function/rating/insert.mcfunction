#arg:i
$data modify storage rhythm_axe:rating_tmp table.best insert $(i) from storage rhythm_axe:rating_tmp entry
scoreboard players operation #sum rating += #r rating
execute unless data storage rhythm_axe:rating_tmp table.best[10] run return 0
execute store result score #drop rating run data get storage rhythm_axe:rating_tmp table.best[10].raw
scoreboard players operation #sum rating -= #drop rating
data remove storage rhythm_axe:rating_tmp table.best[10]
