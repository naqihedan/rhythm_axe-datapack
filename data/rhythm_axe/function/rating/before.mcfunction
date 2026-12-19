#arg:key,mapid
$data modify storage rhythm_axe:rating_tmp ctx set value {key:"$(key)"}
execute unless data storage rhythm_axe:prop {write:1b} run return 0
$execute unless data storage rhythm_axe:maps.$(mapid) rating_constant run return 0
function rhythm_axe:rating/build
$function rhythm_axe:rating/rank {id:"$(mapid)"}
scoreboard players operation #prevRank rating = #rank rating
scoreboard players operation #prevTotal rating = #cents rating
data modify storage rhythm_axe:rating_tmp previous set from storage rhythm_axe:rating_tmp table.total
