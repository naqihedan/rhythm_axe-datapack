#arg:field
# #r → 指定字段的两位小数字符串，#cents 为对应百分值。
scoreboard players operation #cents rating = #r rating
scoreboard players add #cents rating 120
scoreboard players operation #cents rating /= #cent rating
$data modify storage rhythm_axe:rating_tmp fmt.field set value "$(field)"
scoreboard players operation #whole rating = #cents rating
scoreboard players operation #whole rating /= 100 const
scoreboard players operation #frac rating = #cents rating
scoreboard players operation #frac rating %= 100 const
execute store result storage rhythm_axe:rating_tmp fmt.whole int 1 run scoreboard players get #whole rating
execute store result storage rhythm_axe:rating_tmp fmt.frac int 1 run scoreboard players get #frac rating
function rhythm_axe:rating/decimal with storage rhythm_axe:rating_tmp fmt
