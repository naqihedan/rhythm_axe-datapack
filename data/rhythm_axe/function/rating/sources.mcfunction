data modify storage rhythm_axe:rating_tmp source.id set from storage rhythm_axe:rating_tmp sources[0]
data remove storage rhythm_axe:rating_tmp sources[0]
function rhythm_axe:rating/keys with storage rhythm_axe:rating_tmp source
execute if data storage rhythm_axe:rating_tmp sources[0] run function rhythm_axe:rating/sources
