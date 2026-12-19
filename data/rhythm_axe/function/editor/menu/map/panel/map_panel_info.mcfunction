tellraw @s [{"text":"◆ 谱面信息","color":"yellow","bold":true},{"text":" ─────────────","color":"dark_gray","bold":false}]
function rhythm_axe:editor/menu/map/panel/map_panel_title with storage rhythm_axe:prop
tellraw @s [{"text":"  【生成展示实体】","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10002"},"hover_event":{"action":"show_text","value":"在面前生成一个文本展示实体（可用 Axiom 等工具改文字）；谱面已有标题时初始文字就是该标题"}},{"text":" → ","color":"gray","hover_event":{"action":"show_text","value":"① 生成展示实体，预填当前标题\n② 用 Axiom 修改实体文字\n③ 在 60 秒内点击【应用实体文字】\n④ 点击【保存设置】使修改生效"}},{"text":"【应用实体文字】","color":"yellow","click_event":{"action":"run_command","command":"/trigger editor_click set 10003"},"hover_event":{"action":"show_text","value":"把展示实体的文字设为谱面标题（需点【保存设置】才生效）"}}]
tellraw @s [{"text":"谱面 ID   ","color":"gray"},{"nbt":"mapid","storage":"rhythm_axe:maps.editor","color":"white"},{"text":"  [编辑]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10401"},"hover_event":{"action":"show_text","value":"改名立即生效，取消设置不会撤销改名"}}]
tellraw @s [{"text":"曲师      ","color":"gray"},{"nbt":"panel_temp.artist","storage":"rhythm_axe:maps.editor","color":"white"},{"text":"  [编辑]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10101"},"hover_event":{"action":"show_text","value":"编辑曲师"}}]
tellraw @s [{"text":"谱面作者  ","color":"gray"},{"nbt":"panel_temp.charter","storage":"rhythm_axe:maps.editor","color":"white"},{"text":"  [编辑]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10102"},"hover_event":{"action":"show_text","value":"编辑谱面作者"}}]
tellraw @s [{"text":"音乐文件  ","color":"gray"},{"nbt":"panel_temp.music","storage":"rhythm_axe:maps.editor","color":"white"},{"text":"  [编辑]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10201"},"hover_event":{"action":"show_text","value":"编辑音乐文件"}}]
tellraw @s [{"text":" "}]
tellraw @s [{"text":"◆ 时间设置","color":"yellow","bold":true},{"text":" ─────────────","color":"dark_gray","bold":false}]
tellraw @s [{"text":"音乐偏移  ","color":"gray"},{"text":"[-20]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 10802"},"hover_event":{"action":"show_text","value":"音乐延后 -20 ms"}},{"text":" [-1] ","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 10803"},"hover_event":{"action":"show_text","value":"音乐延后 -1 ms"}},{"nbt":"panel_temp.music_offset","storage":"rhythm_axe:maps.editor","color":"gold"},{"text":" ms","color":"gold"},{"text":" [+1]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10804"},"hover_event":{"action":"show_text","value":"音乐延后 +1 ms"}},{"text":" [+20]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10805"},"hover_event":{"action":"show_text","value":"音乐延后 +20 ms"}},{"text":" [输入]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10806"},"hover_event":{"action":"show_text","value":"直接输入谱面音乐偏移（整数毫秒，≥0；time=0 起先静音这么多毫秒再出声）"}}]
# 预览起点 / 预览时长（刻度；大厅总表的 ▶️ 按钮用：从第几刻起播、播多少刻）
# ★ 2026-10-01 取代原「预览音频」字符串字段（那个字段从没有消费者）
#   值：行103 六个按钮 10301/10302 起点 ∓10 刻（0.5 秒）、10303/10304 时长 ∓1 刻（0.05 秒）、
#       10305【使用当前时间】、10306【截到播放头】
#   行尾换成换算后的时间（1 刻 = 50ms）：起点 分:秒.百分秒、时长 秒.百分秒
execute store result score #temp editor run data get storage rhythm_axe:maps.editor panel_temp.preview_start
function rhythm_axe:editor/util/tick_to_time {"src":"#temp","dst":"#tz","unit_ms":"50"}
data modify storage rhythm_axe:prop label set value "预览起点  "
data modify storage rhythm_axe:prop tz_kind set value "start"
data modify storage rhythm_axe:prop m_val set value 10301
data modify storage rhythm_axe:prop p_val set value 10302
function rhythm_axe:editor/menu/map/panel/map_preview_row with storage rhythm_axe:prop
execute store result score #temp editor run data get storage rhythm_axe:maps.editor panel_temp.preview_len
function rhythm_axe:editor/util/tick_to_time {"src":"#temp","dst":"#tz","unit_ms":"50"}
data modify storage rhythm_axe:prop label set value "预览时长  "
data modify storage rhythm_axe:prop tz_kind set value "len"
data modify storage rhythm_axe:prop m_val set value 10303
data modify storage rhythm_axe:prop p_val set value 10304
function rhythm_axe:editor/menu/map/panel/map_preview_row with storage rhythm_axe:prop
tellraw @s [{"text":"结束时间  ","color":"gray"},{"nbt":"panel_temp.end_time","storage":"rhythm_axe:maps.editor","color":"gold"},{"text":"  [编辑]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10501"},"hover_event":{"action":"show_text","value":"编辑结束时间（-1=未定义）"}}]
tellraw @s [{"text":" "}]
tellraw @s [{"text":"◆ 难度设置","color":"yellow","bold":true},{"text":" ─────────────","color":"dark_gray","bold":false}]
function rhythm_axe:rating/editor
