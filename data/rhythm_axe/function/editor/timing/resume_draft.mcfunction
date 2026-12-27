#arg:history_cursor
# 只同步迁移后的时长字段，保留正在编辑的 BPM、拍号等暂存内容。
$data modify storage rhythm_axe:prop resume_points set from storage rhythm_axe:maps.editor history[$(history_cursor)].timing_points
function rhythm_axe:editor/timing/resume_fields with storage rhythm_axe:maps.editor editing
data remove storage rhythm_axe:prop resume_points
