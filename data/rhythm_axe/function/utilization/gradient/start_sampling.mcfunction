# 节点位置乘以 span，避免将文字中间位置先舍入到整数百分比。
data modify storage rhythm_axe:gradient segments set from storage rhythm_axe:gradient sorted
function rhythm_axe:utilization/gradient/segment
