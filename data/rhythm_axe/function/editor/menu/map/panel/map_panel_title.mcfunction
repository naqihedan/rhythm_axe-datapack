#arg:title_comp
# 标题宏独立渲染，异常组件不影响实体操作和第二页的重置入口。
$execute unless data storage rhythm_axe:maps.editor {map_settings_page:2} run tellraw @s [{"text":"谱面标题  ","color":"gray"},$(title_comp),{"text":"  [对话框编辑]","color":"dark_aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10001"},"hover_event":{"action":"show_text","value":"打开对话框编辑标题（限 128 字符；长/复杂组件请用下一行的展示实体通道）"}}]
$execute if data storage rhythm_axe:maps.editor {map_settings_page:2} run tellraw @s [{"text":"谱面标题  ","color":"gray"},$(title_comp)]
