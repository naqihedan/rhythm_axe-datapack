# 删除事件点：前置 prop.index
execute unless data storage rhythm_axe:prop index run tellraw @s [{"text":"[编辑器] 缺少索引（prop.index）","color":"red"}]
execute unless data storage rhythm_axe:prop index run return fail

function rhythm_axe:editor/file/begin
data modify storage rhythm_axe:prop cursor set from storage rhythm_axe:maps.editor history_cursor

function rhythm_axe:editor/event/delete_ with storage rhythm_axe:prop
execute unless data storage rhythm_axe:maps.editor op_label run data modify storage rhythm_axe:maps.editor op_label set value "删除事件"
function rhythm_axe:editor/file/commit
# ★ 事件点改动与音符视觉 / #ed_scale 均无关 → 不需要刷新（2026-10-02）
tellraw @s [{"text":"[编辑器] 已删除事件点 ","color":"green"},{"nbt":"index","storage":"rhythm_axe:prop","color":"aqua"}]

data remove storage rhythm_axe:prop index
data remove storage rhythm_axe:prop cursor
