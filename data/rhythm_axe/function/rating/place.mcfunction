execute store result storage rhythm_axe:rating_tmp slot.i int 1 run scoreboard players get #pos rating
scoreboard players set #ahead rating 1
function rhythm_axe:rating/compare with storage rhythm_axe:rating_tmp slot
execute if score #ahead rating matches 1 run return run function rhythm_axe:rating/insert with storage rhythm_axe:rating_tmp slot
scoreboard players add #pos rating 1
execute if score #pos rating matches ..9 run function rhythm_axe:rating/place
