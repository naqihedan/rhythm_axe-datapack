#arg:label,m_val,p_val,tz_kind
$execute if data storage rhythm_axe:prop {tz_kind:"start"} run tellraw @s [\
{"text":"$(label)","color":"gray"},\
{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set $(m_val)"},"hover_event":{"action":"show_text","value":"减少，起点每次 10 刻，时长每次 1 刻"}},\
{"score":{"name":"#temp","objective":"editor"},"color":"gold"},\
{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set $(p_val)"},"hover_event":{"action":"show_text","value":"增加，起点每次 10 刻，时长每次 1 刻"}},\
{"text":" "},\
{"score":{"name":"#tz_m","objective":"editor"},"color":"white"},\
{"text":":","color":"white"},\
{"score":{"name":"#tz_s10","objective":"editor"},"color":"white"},\
{"score":{"name":"#tz_s1","objective":"editor"},"color":"white"},\
{"text":".","color":"white"},\
{"score":{"name":"#tz_c10","objective":"editor"},"color":"white"},\
{"score":{"name":"#tz_c1","objective":"editor"},"color":"white"},\
{"text":"  "},\
{"text":"[使用当前时间]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10305"},"hover_event":{"action":"show_text","value":"把当前播放刻填进预览起点"}}\
]
$execute unless data storage rhythm_axe:prop {tz_kind:"start"} run tellraw @s [\
{"text":"$(label)","color":"gray"},\
{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set $(m_val)"},"hover_event":{"action":"show_text","value":"减少，起点每次 10 刻，时长每次 1 刻"}},\
{"score":{"name":"#temp","objective":"editor"},"color":"gold"},\
{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set $(p_val)"},"hover_event":{"action":"show_text","value":"增加，起点每次 10 刻，时长每次 1 刻"}},\
{"text":" "},\
{"score":{"name":"#tz_ls","objective":"editor"},"color":"white"},\
{"text":".","color":"white"},\
{"score":{"name":"#tz_lc10","objective":"editor"},"color":"white"},\
{"score":{"name":"#tz_lc1","objective":"editor"},"color":"white"},\
{"text":" 秒  ","color":"white"},\
{"text":"[截到播放头]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10306"},"hover_event":{"action":"show_text","value":"预览时长 = 起点到当前播放头的时差（播放头早于预览点时不修改预览时长，并提示）"}}\
]
data remove storage rhythm_axe:prop label
data remove storage rhythm_axe:prop m_val
data remove storage rhythm_axe:prop p_val
data remove storage rhythm_axe:prop tz_kind
