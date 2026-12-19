#arg:constant,points,grade,round,old,new,gain,prev,total,color,sign,delta,rank,status
$tellraw @s ["",{"text":"定数 $(constant)  ","color":"gold"},"$(points) 分 · 固定评级 $(grade)  ",{"text":"本次 Rating $(round)","color":"aqua"}]
$tellraw @s ["历史最佳  $(old) → $(new)  (+$(gain))   ",{"text":"$(status)","color":"green"}]
$tellraw @s ["总 Rating  $(prev) → $(total)  ",{"text":"($(sign)$(delta))","color":"$(color)"},"   Best 10 · $(rank)"]
