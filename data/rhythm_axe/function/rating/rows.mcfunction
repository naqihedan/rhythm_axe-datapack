function rhythm_axe:rating/row with storage rhythm_axe:rating_tmp rows[0]
data remove storage rhythm_axe:rating_tmp rows[0]
execute if data storage rhythm_axe:rating_tmp rows[0] run function rhythm_axe:rating/rows
