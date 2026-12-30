# 撤销：cursor-1（不小于 0）
execute store result score #temp_cursor editor run data get storage rhythm_axe:maps.editor history_cursor
execute if score #temp_cursor editor matches 0 run tellraw @s [{"text":"[编辑器] 已经是最早的状态了，无法撤销","color":"yellow"}]
execute if score #temp_cursor editor matches 0 run return fail
data modify storage rhythm_axe:maps.editor feedback set value "已撤销"
# 撤销反馈带【重做】按钮（show_feedback 依光标位置判断：撤销后 cursor<末尾 → 可重做）
# 被撤销的操作名 = 被离开的那份快照自己的 _op（旧 cursor 指向的快照，就是本次撤销掉的操作）
execute store result storage rhythm_axe:prop cursor int 1 run scoreboard players get #temp_cursor editor
# 标签函数读取 history[cursor]._op；读不到则保留通用文案「已撤销」
function rhythm_axe:editor/file/undo_label with storage rhythm_axe:prop
data remove storage rhythm_axe:prop cursor
execute store result storage rhythm_axe:maps.editor history_cursor int 1 run scoreboard players remove #history_cursor editor 1
function rhythm_axe:editor/refresh
