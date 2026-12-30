#arg:cursor
# 撤销标签：被撤销快照 history[cursor]._op（cursor = 撤销前的游标）
$execute if data storage rhythm_axe:maps.editor history[$(cursor)]._op run data modify storage rhythm_axe:prop lb set from storage rhythm_axe:maps.editor history[$(cursor)]._op
execute if data storage rhythm_axe:prop lb run function rhythm_axe:editor/file/undo_label_go with storage rhythm_axe:prop
data remove storage rhythm_axe:prop lb
