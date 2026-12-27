#arg: mapid
# 操作行【编辑】：先停预览、收起总表，然后走既有编辑器入口。
# 编辑器入口自带单人锁 / "已在编辑同一张"提示 / 切换谱面确认（面板 15），这里不重复。
# ★ 2026-12-27 加守卫（与 map_list/maps/play 同款，调用方 sel/act 只保证 sel 非空）：
#   谱面必须还在正式存储 —— 否则 editor/editor → editor/open 会走 create_new，用默认模板建一张同 id 的空谱。
# 已在本编辑器里（@s 带 editor_active）时不再拦：切谱面的确认面板（面板 15）由 editor/editor 自己处理。
$execute unless data storage rhythm_axe:maps.$(mapid) id unless entity @s[tag=editor_active] run tellraw @s [{"text":"[大厅] ","color":"gold"},{"text":"找不到谱面 ","color":"gray"},{"text":"$(mapid)","color":"gold"},{"text":"，无法进入编辑器","color":"gray"}]
$execute unless data storage rhythm_axe:maps.$(mapid) id unless entity @s[tag=editor_active] run return fail
function rhythm_axe:map_list/preview/stop
function rhythm_axe:map_list/close
$function rhythm_axe:editor/editor {mapid:"$(mapid)"}
