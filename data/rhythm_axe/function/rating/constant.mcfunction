scoreboard players operation #whole rating = #d rating
scoreboard players operation #whole rating /= 10 const
scoreboard players operation #frac rating = #d rating
scoreboard players operation #frac rating %= 10 const
execute store result storage rhythm_axe:rating_tmp fmt.whole int 1 run scoreboard players get #whole rating
execute store result storage rhythm_axe:rating_tmp fmt.frac int 1 run scoreboard players get #frac rating
function rhythm_axe:rating/tenth with storage rhythm_axe:rating_tmp fmt
