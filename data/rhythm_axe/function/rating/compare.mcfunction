#arg:i
$execute unless data storage rhythm_axe:rating_tmp table.best[$(i)] run return 0
$execute store result score #other rating run data get storage rhythm_axe:rating_tmp table.best[$(i)].raw
execute if score #r rating > #other rating run return 0
scoreboard players set #ahead rating 0
execute if score #r rating < #other rating run return 0
$execute store result score #other rating run data get storage rhythm_axe:rating_tmp table.best[$(i)].score
execute if score #p rating > #other rating run scoreboard players set #ahead rating 1
execute unless score #p rating = #other rating run return 0
$data modify storage rhythm_axe:rating_tmp pair.b set from storage rhythm_axe:rating_tmp table.best[$(i)].id
data modify storage rhythm_axe:rating_tmp pair.a set from storage rhythm_axe:rating_tmp entry.id
function rhythm_axe:rating/lex
