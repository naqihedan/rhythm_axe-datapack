#arg:start,slope,offset,grade
$scoreboard players remove #r rating $(start)
$scoreboard players set #factor rating $(slope)
scoreboard players operation #r rating *= #factor rating
$scoreboard players set #offset rating $(offset)
scoreboard players operation #r rating += #offset rating
$data modify storage rhythm_axe:rating_tmp grade set value "$(grade)"
