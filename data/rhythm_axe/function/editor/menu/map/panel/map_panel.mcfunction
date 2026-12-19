# 谱面设置面板：显示暂存副本 panel_temp 的值 + 编辑按钮；修改只动暂存，【保存设置】才写回并进历史
# 文本组件 26.x 命名：click_event（run_command 用 command）、hover_event（show_text 用 value）
# ★ 清屏：默认自己清 10 行；调用方若已自己清过（`maps.editor.skip_clear`）则跳过 ——
#   用于「清屏 → 反馈 → 面板」这种把反馈排在十行换行下面的排版（见 map_title_display_copy 的复制成功提示）
execute unless data storage rhythm_axe:maps.editor skip_clear run function rhythm_axe:editor/menu/clear_lines
function rhythm_axe:editor/menu/show_feedback
tellraw @s [{"text":"========谱面设置========","color":"gold","bold":true}]
# 标题复制到 prop 暂存 → 由 utilization/title_comp 生成"标题组件" title_comp 供宏注入
# （JSON 组件字符串直接注入；裸纯文本合成字面组件；复合/列表交给 nbt+interpret 解析）
data remove storage rhythm_axe:prop title
data modify storage rhythm_axe:prop title set from storage rhythm_axe:maps.editor panel_temp.title
# 兜底：title 缺失/为空时给占位，避免标题行空白
execute unless data storage rhythm_axe:prop title run data modify storage rhythm_axe:prop title set value "(无标题)"
execute if data storage rhythm_axe:prop {title:""} run data modify storage rhythm_axe:prop title set value "(无标题)"
data modify storage rhythm_axe:prop src set value "rhythm_axe:prop"
execute if data storage rhythm_axe:prop title run function rhythm_axe:utilization/title_comp with storage rhythm_axe:prop
execute unless data storage rhythm_axe:maps.editor {map_settings_page:2} run function rhythm_axe:editor/menu/map/panel/map_panel_info
execute if data storage rhythm_axe:maps.editor {map_settings_page:2} run function rhythm_axe:editor/menu/map/panel/map_panel_play
data remove storage rhythm_axe:prop title
data remove storage rhythm_axe:prop title_comp

tellraw @s [{"text":"       【取消】","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11402"},"hover_event":{"action":"show_text","value":"丢弃修改并返回主菜单"}},{"text":"   【保存设置】","color":"green","bold":true,"click_event":{"action":"run_command","command":"/trigger editor_click set 11401"},"hover_event":{"action":"show_text","value":"把修改写回谱面（可撤销）"}}]
tellraw @s [{"text":"    两页一起保存，改 ID 立即生效","color":"gray","italic":true}]
execute unless data storage rhythm_axe:maps.editor {map_settings_page:2} run tellraw @s [{"text":"    【上一页】","color":"dark_gray"},{"text":"  1/2页  ","color":"yellow"},{"text":"【下一页】","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 11411"},"hover_event":{"action":"show_text","value":"查看初始位置、游玩设置与标题重置"}}]
execute if data storage rhythm_axe:maps.editor {map_settings_page:2} run tellraw @s [{"text":"    【上一页】","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 11410"},"hover_event":{"action":"show_text","value":"返回谱面信息与时间设置"}},{"text":"  2/2页  ","color":"yellow"},{"text":"【下一页】","color":"dark_gray"}]
