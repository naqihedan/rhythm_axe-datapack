# 重做：cursor+1（不大于 history 长度-1）
execute store result score #history_size editor run data get storage rhythm_axe:maps.editor history
execute store result score #temp_cursor editor run data get storage rhythm_axe:maps.editor history_cursor
scoreboard players add #temp_cursor editor 1
execute if score #temp_cursor editor >= #history_size editor run tellraw @s [{"text":"[编辑器] 已经是最新的状态了，无法重做","color":"yellow"}]
execute if score #temp_cursor editor >= #history_size editor run return fail
data modify storage rhythm_axe:maps.editor feedback set value "已重做"
# 被恢复的操作名 = 将要恢复的那份快照自己的 _op（新 cursor 指向的快照）
execute store result storage rhythm_axe:prop cursor int 1 run scoreboard players get #temp_cursor editor
# 标签函数读取 history[cursor]._op；读不到则保留通用文案「已重做」
function rhythm_axe:editor/file/redo_label with storage rhythm_axe:prop
data remove storage rhythm_axe:prop cursor
execute store result storage rhythm_axe:maps.editor history_cursor int 1 run scoreboard players add #history_cursor editor 1
function rhythm_axe:editor/refresh
