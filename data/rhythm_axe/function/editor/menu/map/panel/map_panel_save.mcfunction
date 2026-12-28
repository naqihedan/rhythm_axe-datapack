# 保存谱面设置：暂存副本 merge 回工作副本（一次历史快照），关闭面板回主菜单
# 关闭面板 → 顺手清掉标题展示实体（Axiom 改标题通道，见 map_title_display_clear）
function rhythm_axe:editor/menu/map/ops/map_title_display_clear
function rhythm_axe:editor/file/begin
data modify storage rhythm_axe:maps.editor op_label set value "谱面信息修改"
data modify storage rhythm_axe:prop cursor set from storage rhythm_axe:maps.editor history_cursor
function rhythm_axe:editor/menu/map/panel/map_panel_save_ with storage rhythm_axe:prop
data modify storage rhythm_axe:maps.editor timing_dirty set value 1b
function rhythm_axe:editor/file/commit
execute unless score #anchor_ok editor matches 1 run return fail
function rhythm_axe:editor/refresh
data modify storage rhythm_axe:maps.editor feedback set value "已保存谱面设置"
data remove storage rhythm_axe:title_editor draft
data remove storage rhythm_axe:maps.editor panel_temp
data remove storage rhythm_axe:maps.editor map_settings_page
data remove storage rhythm_axe:prop cursor
# ★ 2026-09-12：菜单渲染推迟到下一 tick（refresh 已经重建了整表视觉，同刻渲染会挤爆命令链）
schedule function rhythm_axe:editor/menu/main_next 1t
