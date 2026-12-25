#arg:name,total,color,sign,delta
# 结算玩家行（rating 已计算）：名称 - 总 Rating - 增减量
$tellraw @a [{"text":"   $(name)","color":"white"},{"text":"   $(total)","color":"aqua","bold":true},{"text":" (","color":"dark_gray"},{"text":"$(sign)$(delta)","color":"$(color)"},{"text":")","color":"dark_gray"}]