#arg: mapid
# 选中项校验（@s = 查看者/操作者）：sel 指向的谱面已不在正式存储（被删/改名）⇒ 取消选中 + 停预览 + 提示
# 返回 1 = 选中项有效；0 = 已失效并被清掉。
# 调用点：map_list/maps/list_open（渲染前，清掉后本次渲染自然按「未选中」走）、map_list/sel/act（执行前，需自己重绘）
$execute if data storage rhythm_axe:maps.$(mapid) id run return 1
data remove storage rhythm_axe:map_list sel
function rhythm_axe:map_list/preview/stop
tellraw @s [{"text":"[大厅] ","color":"gold"},{"text":"选中的谱面已不存在，已取消选中","color":"gray"}]
return 0