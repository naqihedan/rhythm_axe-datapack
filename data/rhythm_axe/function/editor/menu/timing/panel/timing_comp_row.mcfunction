#arg:auto,even,single
$execute if score #comp editor matches ..0 run tellraw @s [{"text":"衔接方式：","color":"gray","hover_event":{"action":"show_text","value":"把上一段的时间差分配到游戏刻。"}},\
{"text":"【自动】","color":"$(auto)","hover_event":{"action":"show_text","value":"由末尾最多 4 个完整刻分担。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11007"}},\
{"text":" 【均摊】","color":"$(even)","hover_event":{"action":"show_text","value":"整段所有刻平均分配时长。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11004"}},\
{"text":" 【单刻】","color":"$(single)","hover_event":{"action":"show_text","value":"剩余时间单独占一刻。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11003"}},\
{"text":"   [-] ","color":"green","hover_event":{"action":"show_text","value":"减少参与补偿的完整刻数。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11001"}},\
{"text":"自定","color":"gray","hover_event":{"action":"show_text","value":"用两侧按钮指定补偿刻数。"}},\
{"text":" [+]","color":"green","hover_event":{"action":"show_text","value":"增加参与补偿的完整刻数。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11002"}}]
$execute if score #comp editor matches 1.. run tellraw @s [{"text":"衔接方式：","color":"gray","hover_event":{"action":"show_text","value":"把上一段的时间差分配到游戏刻。"}},\
{"text":"【自动】","color":"$(auto)","hover_event":{"action":"show_text","value":"由末尾最多 4 个完整刻分担。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11007"}},\
{"text":" 【均摊】","color":"$(even)","hover_event":{"action":"show_text","value":"整段所有刻平均分配时长。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11004"}},\
{"text":" 【单刻】","color":"$(single)","hover_event":{"action":"show_text","value":"剩余时间单独占一刻。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11003"}},\
{"text":"   [-] ","color":"green","hover_event":{"action":"show_text","value":"减少参与补偿的完整刻数。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11001"}},\
{"color":"green","hover_event":{"action":"show_text","value":"手动指定上一段末尾参与补偿的刻数。"},"score":{"name":"#comp","objective":"editor"}},\
{"text":" 刻","color":"green","hover_event":{"action":"show_text","value":"当前为手动补偿。"}},\
{"text":" [+]","color":"green","hover_event":{"action":"show_text","value":"增加参与补偿的完整刻数。"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11002"}}]
