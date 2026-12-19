#arg:key
$execute if data storage rhythm_axe:rating_tmp board.seen."$(key)" run return 0
$data modify storage rhythm_axe:rating_tmp board.seen."$(key)" set value 1b
$execute unless data storage rhythm_axe:rating players."$(key)".best[0] run return 0
$data modify storage rhythm_axe:rating_tmp board.player set from storage rhythm_axe:rating players."$(key)"
$data modify storage rhythm_axe:rating_tmp board.player.key set value "$(key)"
data modify storage rhythm_axe:rating_tmp board.player.name set value "未知玩家"
data modify storage rhythm_axe:rating_tmp board.player.id set from storage rhythm_axe:rating_tmp board.player.best[0].id
function rhythm_axe:rating/board_read with storage rhythm_axe:rating_tmp board.player
data remove storage rhythm_axe:rating_tmp board.player.best
execute store result score #points rating run data get storage rhythm_axe:rating_tmp board.player.cents
scoreboard players set #at rating 0
function rhythm_axe:rating/board_place
