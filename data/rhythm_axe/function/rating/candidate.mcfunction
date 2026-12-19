#arg:key,id
$execute unless data storage rhythm_axe:scores $(key)."$(id)".score run return 0
$execute unless data storage rhythm_axe:maps.$(id) id run return 0
$execute unless data storage rhythm_axe:maps.$(id) rating_constant run return 0
$execute if data storage rhythm_axe:rating_tmp table.best[{id:"$(id)"}] run return 0
$execute store result score #d rating run data get storage rhythm_axe:maps.$(id) rating_constant 1
execute unless score #d rating matches 1..999 run return 0
$execute store result score #p rating run data get storage rhythm_axe:scores $(key)."$(id)".score 1
function rhythm_axe:rating/calculate
execute unless score #r rating matches 1.. run return 0
$data modify storage rhythm_axe:rating_tmp entry set value {id:"$(id)"}
execute store result storage rhythm_axe:rating_tmp entry.score int 1 run scoreboard players get #p rating
execute store result storage rhythm_axe:rating_tmp entry.raw int 1 run scoreboard players get #r rating
data modify storage rhythm_axe:rating_tmp entry.grade set from storage rhythm_axe:rating_tmp grade
function rhythm_axe:rating/constant
data modify storage rhythm_axe:rating_tmp entry.constant set from storage rhythm_axe:rating_tmp constant
function rhythm_axe:rating/format {field:"entry.value"}
scoreboard players set #pos rating 0
function rhythm_axe:rating/place
