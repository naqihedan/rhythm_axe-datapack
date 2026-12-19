#arg:rank,constant,title_comp,score,grade,value
$tellraw @s ["",{"text":"#$(rank)  ","color":"gold"},{"text":"$(constant)","color":"yellow"},{"text":" · ","color":"dark_gray"},$(title_comp),{"text":"  $(score) ","color":"gray"},{"text":"$(grade)","color":"green"},{"text":"  $(value)","color":"aqua","bold":true}]
