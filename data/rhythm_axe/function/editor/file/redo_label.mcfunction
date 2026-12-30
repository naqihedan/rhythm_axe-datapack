#arg:cursor
# 重做标签：被恢复快照 history[cursor]._op（cursor = 重做后的游标）
$execute if data storage rhythm_axe:maps.editor history[$(cursor)]._op run data modify storage rhythm_axe:prop lb set from storage rhythm_axe:maps.editor history[$(cursor)]._op
execute if data storage rhythm_axe:prop lb run function rhythm_axe:editor/file/redo_label_go with storage rhythm_axe:prop
data remove storage rhythm_axe:prop lb
