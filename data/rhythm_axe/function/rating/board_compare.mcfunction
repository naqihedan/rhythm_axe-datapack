#arg:i
$execute if data storage rhythm_axe:rating_tmp board.top[$(i)] store result score #threshold rating run data get storage rhythm_axe:rating_tmp board.top[$(i)].cents
$execute if score #points rating > #threshold rating run data modify storage rhythm_axe:rating_tmp board.top insert $(i) from storage rhythm_axe:rating_tmp board.player
data remove storage rhythm_axe:rating_tmp board.top[10]
