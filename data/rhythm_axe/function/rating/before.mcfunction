#arg:key,mapid
# 结算「写回前」快照：给 after 准备旧总 Rating 基线（#prevTotal）。
# ★ 2026-12-21：原「历史最佳 / 总 Rating / Best 10 排名」三行展示已删除，
#   故这里不再算 previous / 单曲排名（#prevRank），只保留 after 需要的基线。
$data modify storage rhythm_axe:rating_tmp ctx set value {key:"$(key)"}
execute unless data storage rhythm_axe:prop {write:1b} run return 0
$execute unless data storage rhythm_axe:maps.$(mapid) rating_constant run return 0
function rhythm_axe:rating/build
scoreboard players operation #prevTotal rating = #cents rating
