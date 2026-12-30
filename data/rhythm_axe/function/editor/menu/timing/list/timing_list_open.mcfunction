# 时间点列表：分页显示（每页 17 个），页码存 maps.editor.timing_page（不进按钮值）
# 剪贴板会话：行级复制仅在当前编辑器会话内保留，退出编辑器时统一清空
function rhythm_axe:editor/menu/clear_lines
function rhythm_axe:editor/menu/show_feedback
data modify storage rhythm_axe:maps.editor current_panel set value 3
tellraw @s [{"text":"====时间点列表====","color":"gold","bold":true}]
# 时间点总数 → #timing_total；总页数 #timing_pages = ceil(n/17)，n=0 视为 1 页
data modify storage rhythm_axe:prop cursor set from storage rhythm_axe:maps.editor history_cursor
function rhythm_axe:editor/menu/timing/list/timing_list_count with storage rhythm_axe:prop
data remove storage rhythm_axe:prop cursor
scoreboard players operation #timing_pages editor = #timing_total editor
scoreboard players add #timing_pages editor 16
scoreboard players set #temp_playhead editor 17
scoreboard players operation #timing_pages editor /= #temp_playhead editor
execute if score #timing_pages editor matches ..0 run scoreboard players set #timing_pages editor 1
# 当前页缺省 0，越界钳制到最后一页（页号用专用计分项 #timing_page）
execute unless data storage rhythm_axe:maps.editor timing_page run data modify storage rhythm_axe:maps.editor timing_page set value 0
execute store result score #timing_page editor run data get storage rhythm_axe:maps.editor timing_page
execute if score #timing_page editor >= #timing_pages editor run function rhythm_axe:editor/menu/timing/list/timing_list_page_clamp
execute store result score #timing_page editor run data get storage rhythm_axe:maps.editor timing_page
# 遍历参数：start = page×17、end = start+16
scoreboard players operation #temp_playhead editor = #timing_page editor
scoreboard players set #temp_cursor editor 17
scoreboard players operation #temp_playhead editor *= #temp_cursor editor
execute store result storage rhythm_axe:prop index int 1 run scoreboard players get #temp_playhead editor
execute store result storage rhythm_axe:prop start int 1 run scoreboard players get #temp_playhead editor
scoreboard players add #temp_playhead editor 16
execute store result storage rhythm_axe:prop end int 1 run scoreboard players get #temp_playhead editor
data modify storage rhythm_axe:prop cursor set from storage rhythm_axe:maps.editor history_cursor
function rhythm_axe:editor/menu/timing/list/timing_list_row with storage rhythm_axe:prop
data remove storage rhythm_axe:prop cursor
data remove storage rhythm_axe:prop index
data remove storage rhythm_axe:prop start
data remove storage rhythm_axe:prop end
data remove storage rhythm_axe:prop edit_val
data remove storage rhythm_axe:prop copy_val
data remove storage rhythm_axe:prop paste_val
data remove storage rhythm_axe:prop delete_val
data remove storage rhythm_axe:prop is_red
data remove storage rhythm_axe:prop prev
# 翻页行（上一页/下一页按可用性显示红绿；页码显示用专用计分项防被遍历破坏）
scoreboard players operation #page_show editor = #timing_page editor
scoreboard players add #page_show editor 1
scoreboard players operation #temp_playhead editor = #timing_pages editor
scoreboard players remove #temp_playhead editor 1
execute if score #timing_page editor matches 1.. if score #timing_page editor < #temp_playhead editor run tellraw @s [{"text":""},\
{"text":"【上一页】","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10181"},"hover_event":{"action":"show_text","value":"上一页"}},\
{"text":" ","color":"white"},{"score":{"name":"#page_show","objective":"editor"},"color":"white"},{"text":"/","color":"gray"},{"score":{"name":"#timing_pages","objective":"editor"},"color":"white"},{"text":" 共","color":"gray"},{"score":{"name":"#timing_total","objective":"editor"},"color":"white"},{"text":"个时间点","color":"gray"},\
{"text":" 【下一页】","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10182"},"hover_event":{"action":"show_text","value":"下一页"}}\
]
execute if score #timing_page editor matches 1.. unless score #timing_page editor < #temp_playhead editor run tellraw @s [{"text":""},\
{"text":"【上一页】","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10181"},"hover_event":{"action":"show_text","value":"上一页"}},\
{"text":" ","color":"white"},{"score":{"name":"#page_show","objective":"editor"},"color":"white"},{"text":"/","color":"gray"},{"score":{"name":"#timing_pages","objective":"editor"},"color":"white"},{"text":" 共","color":"gray"},{"score":{"name":"#timing_total","objective":"editor"},"color":"white"},{"text":"个时间点","color":"gray"},\
{"text":" 【下一页】","color":"red"}\
]
execute unless score #timing_page editor matches 1.. if score #timing_page editor < #temp_playhead editor run tellraw @s [\
{"text":"【上一页】","color":"red"},\
{"text":" ","color":"white"},{"score":{"name":"#page_show","objective":"editor"},"color":"white"},{"text":"/","color":"gray"},{"score":{"name":"#timing_pages","objective":"editor"},"color":"white"},{"text":" 共","color":"gray"},{"score":{"name":"#timing_total","objective":"editor"},"color":"white"},{"text":"个时间点","color":"gray"},\
{"text":" 【下一页】","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10182"},"hover_event":{"action":"show_text","value":"下一页"}}\
]
execute unless score #timing_page editor matches 1.. unless score #timing_page editor < #temp_playhead editor run tellraw @s [\
{"text":"【上一页】","color":"red"},\
{"text":" ","color":"white"},{"score":{"name":"#page_show","objective":"editor"},"color":"white"},{"text":"/","color":"gray"},{"score":{"name":"#timing_pages","objective":"editor"},"color":"white"},{"text":" 共","color":"gray"},{"score":{"name":"#timing_total","objective":"editor"},"color":"white"},{"text":"个时间点","color":"gray"},\
{"text":" 【下一页】","color":"red"}\
]
tellraw @s [\
{"text":"【新增一个时间点】","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10180"},"hover_event":{"action":"show_text","value":"在播放头位置新增时间点"}},\
{"text":"  【返回】","color":"dark_aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 1"},"hover_event":{"action":"show_text","value":"返回主菜单"}}\
]
