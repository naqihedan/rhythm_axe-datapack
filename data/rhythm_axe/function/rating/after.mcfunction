#arg:key,mapid
# 结算 Rating 结果（每人一份）：只算结算玩家行要用的东西 —— 新总 Rating（total）与增减量（delta + color/sign）。
# ★ 2026-12-21：原「定数/本次 Rating」「历史最佳」「总 Rating」三行展示已删除，
#   单曲 Rating / 旧值 / 新值 / 排名 / 状态等字段随之停算（结果只被 rating/result_row 消费）。
# before 已把旧总 Rating 存进 #prevTotal；本局写回成功时 build 重算得到新值。
$data modify storage rhythm_axe:rating_tmp results."$(key)" set value {reason:"本局不计入 Rating（自动模式 / 未跑完 / 人数不符合要求）"}
execute unless data storage rhythm_axe:prop {write:1b} run return 0
$execute store result score #chart rating run data get storage rhythm_axe:maps.$(mapid) rating_constant 1
$execute unless score #chart rating matches 1..999 run data modify storage rhythm_axe:rating_tmp results."$(key)".reason set value "未定级谱面，本局不计入 Rating"
execute unless score #chart rating matches 1..999 run return 0
data modify storage rhythm_axe:rating_tmp info set value {}
execute if score #hs_should play_state matches 1 run function rhythm_axe:rating/build
execute unless score #hs_should play_state matches 1 run scoreboard players operation #cents rating = #prevTotal rating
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
$data modify storage rhythm_axe:rating_tmp results."$(key)" set from storage rhythm_axe:rating_tmp info