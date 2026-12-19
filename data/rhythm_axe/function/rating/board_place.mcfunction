execute store result storage rhythm_axe:rating_tmp board.i int 1 run scoreboard players get #at rating
scoreboard players set #threshold rating -1
function rhythm_axe:rating/board_compare with storage rhythm_axe:rating_tmp board
execute if score #points rating > #threshold rating run return 0
scoreboard players add #at rating 1
execute if score #at rating matches ..9 run function rhythm_axe:rating/board_place
