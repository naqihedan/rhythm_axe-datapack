#arg:abs_text
# Mod 已格式化毫秒和预览刻。用文本组件避免 NBT 字符串的引号。
$execute unless data storage rhythm_axe:maps.editor editing.temp.music_time run tellraw @s [{"text":"实际时间：","color":"gray","hover_event":{"action":"show_text","value":"音频中的毫秒位置和对应游戏刻。"}},\
{"text":"$(abs_text)","color":"aqua","hover_event":{"action":"show_text","value":"确认后按这里的预览位置生效。"}}]
$execute if data storage rhythm_axe:maps.editor editing.temp.music_time run tellraw @s [{"text":"实际时间：","color":"gray","hover_event":{"action":"show_text","value":"音频中的毫秒位置和对应游戏刻。"}},\
{"text":"$(abs_text)","color":"aqua","hover_event":{"action":"show_text","value":"确认后按这里的预览位置生效。"}},\
{"text":"  [-10]","color":"green","hover_event":{"action":"show_text","value":"提前 10 毫秒"},"click_event":{"action":"run_command","command":"/trigger editor_click set 10801"}},\
{"text":" [-1]","color":"green","hover_event":{"action":"show_text","value":"提前 1 毫秒"},"click_event":{"action":"run_command","command":"/trigger editor_click set 10802"}},\
{"text":" [+1]","color":"green","hover_event":{"action":"show_text","value":"推迟 1 毫秒"},"click_event":{"action":"run_command","command":"/trigger editor_click set 10803"}},\
{"text":" [+10]","color":"green","hover_event":{"action":"show_text","value":"推迟 10 毫秒"},"click_event":{"action":"run_command","command":"/trigger editor_click set 10804"}}]
