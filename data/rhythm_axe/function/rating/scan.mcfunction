data modify storage rhythm_axe:rating_tmp ctx.id set from storage rhythm_axe:rating_tmp maps[0]
data remove storage rhythm_axe:rating_tmp maps[0]
function rhythm_axe:rating/candidate with storage rhythm_axe:rating_tmp ctx
execute if data storage rhythm_axe:rating_tmp maps[0] run function rhythm_axe:rating/scan
