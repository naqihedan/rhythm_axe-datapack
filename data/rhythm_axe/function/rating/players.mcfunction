data modify storage rhythm_axe:rating_tmp ctx.key set from storage rhythm_axe:rating_tmp keys[0]
data remove storage rhythm_axe:rating_tmp keys[0]
function rhythm_axe:rating/missing with storage rhythm_axe:rating_tmp ctx
execute if data storage rhythm_axe:rating_tmp board run function rhythm_axe:rating/board_player with storage rhythm_axe:rating_tmp ctx
execute if data storage rhythm_axe:rating_tmp keys[0] run function rhythm_axe:rating/players
