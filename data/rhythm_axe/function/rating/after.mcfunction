#arg:key,mapid,score
$data modify storage rhythm_axe:rating_tmp results."$(key)" set value {reason:"本局不计入 Rating（自动模式或未完成）"}
execute unless data storage rhythm_axe:prop {write:1b} run return 0
$execute store result score #chart rating run data get storage rhythm_axe:maps.$(mapid) rating_constant 1
$execute unless score #chart rating matches 1..999 run data modify storage rhythm_axe:rating_tmp results."$(key)".reason set value "未定级谱面，本局不计入 Rating"
execute unless score #chart rating matches 1..999 run return 0
data modify storage rhythm_axe:rating_tmp info set value {}
execute if score #hs_should play_state matches 1 run function rhythm_axe:rating/build
execute unless score #hs_should play_state matches 1 run scoreboard players operation #cents rating = #prevTotal rating
$function rhythm_axe:rating/rank {id:"$(mapid)"}
data modify storage rhythm_axe:rating_tmp info.prev set from storage rhythm_axe:rating_tmp previous
data modify storage rhythm_axe:rating_tmp info.total set from storage rhythm_axe:rating_tmp table.total
scoreboard players operation #diff rating = #cents rating
scoreboard players operation #diff rating -= #prevTotal rating
data modify storage rhythm_axe:rating_tmp info.color set value "gray"
data modify storage rhythm_axe:rating_tmp info.sign set value ""
execute if score #diff rating matches 1.. run data modify storage rhythm_axe:rating_tmp info.color set value "green"
execute if score #diff rating matches 1.. run data modify storage rhythm_axe:rating_tmp info.sign set value "+"
execute if score #diff rating matches ..-1 run data modify storage rhythm_axe:rating_tmp info.color set value "red"
execute if score #diff rating matches ..-1 run data modify storage rhythm_axe:rating_tmp info.sign set value "-"
scoreboard players set #r rating 0
execute if score #diff rating matches ..-1 run scoreboard players operation #r rating -= #diff rating
execute if score #diff rating matches 1.. run scoreboard players operation #r rating = #diff rating
scoreboard players operation #r rating *= #cent rating
function rhythm_axe:rating/format {field:"info.delta"}
scoreboard players operation #d rating = #chart rating
function rhythm_axe:rating/constant
data modify storage rhythm_axe:rating_tmp info.constant set from storage rhythm_axe:rating_tmp constant
$scoreboard players set #p rating $(score)
function rhythm_axe:rating/calculate
$data modify storage rhythm_axe:rating_tmp info.points set value $(score)
data modify storage rhythm_axe:rating_tmp info.grade set from storage rhythm_axe:rating_tmp grade
function rhythm_axe:rating/format {field:"info.round"}
scoreboard players operation #p rating = #hs_old play_state
function rhythm_axe:rating/calculate
function rhythm_axe:rating/format {field:"info.old"}
scoreboard players operation #prior rating = #cents rating
scoreboard players operation #p rating > #hs_new play_state
function rhythm_axe:rating/calculate
function rhythm_axe:rating/format {field:"info.new"}
scoreboard players operation #cents rating -= #prior rating
scoreboard players operation #r rating = #cents rating
scoreboard players operation #r rating *= #cent rating
function rhythm_axe:rating/format {field:"info.gain"}
data modify storage rhythm_axe:rating_tmp info.status set value ""
execute if score #hs_should play_state matches 1 if score #p rating > #hs_old play_state if score #p rating matches 80000.. run data modify storage rhythm_axe:rating_tmp info.status set value "NEW BEST"
execute if score #prevRank rating matches 0 if score #rank rating matches 1.. run data modify storage rhythm_axe:rating_tmp info.status set value "NEW ENTRY"
execute if score #rank rating matches 1.. if score #rank rating < #prevRank rating run data modify storage rhythm_axe:rating_tmp info.status set value "↑ NEW BEST"
$data modify storage rhythm_axe:rating_tmp results."$(key)" set from storage rhythm_axe:rating_tmp info
