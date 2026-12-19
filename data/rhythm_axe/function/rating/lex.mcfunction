# 仅在原始 Rating、分数都相同的情况下按谱面 ID 的字符顺序比较。
execute if data storage rhythm_axe:rating_tmp pair{a:""} run scoreboard players set #ahead rating 1
execute if data storage rhythm_axe:rating_tmp pair{a:""} run return 0
execute if data storage rhythm_axe:rating_tmp pair{b:""} run return 0
data modify storage rhythm_axe:rating_tmp chars.a set string storage rhythm_axe:rating_tmp pair.a 0 1
data modify storage rhythm_axe:rating_tmp chars.b set string storage rhythm_axe:rating_tmp pair.b 0 1
function rhythm_axe:rating/char with storage rhythm_axe:rating_tmp chars
execute if score #a rating < #b rating run scoreboard players set #ahead rating 1
execute unless score #a rating = #b rating run return 0
data modify storage rhythm_axe:rating_tmp pair.a set string storage rhythm_axe:rating_tmp pair.a 1
data modify storage rhythm_axe:rating_tmp pair.b set string storage rhythm_axe:rating_tmp pair.b 1
function rhythm_axe:rating/lex
