scoreboard players add #place rating 1
execute store result storage rhythm_axe:rating_tmp board.top[0].rank int 1 run scoreboard players get #place rating
function rhythm_axe:rating/board_line with storage rhythm_axe:rating_tmp board.top[0]
data remove storage rhythm_axe:rating_tmp board.top[0]
execute if data storage rhythm_axe:rating_tmp board.top[0] run function rhythm_axe:rating/board_rows
