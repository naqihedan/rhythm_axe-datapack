#arg:ref
$execute unless data storage rhythm_axe:prop resume_points[$(ref)].remainder_ms run return fail
data remove storage rhythm_axe:maps.editor editing.temp.music_time
$execute if data storage rhythm_axe:prop resume_points[$(ref)].mode run data modify storage rhythm_axe:maps.editor editing.temp.mode set from storage rhythm_axe:prop resume_points[$(ref)].mode
$execute if data storage rhythm_axe:prop resume_points[$(ref)].remainder_ms run data modify storage rhythm_axe:maps.editor editing.temp.remainder_ms set from storage rhythm_axe:prop resume_points[$(ref)].remainder_ms
$execute if data storage rhythm_axe:prop resume_points[$(ref)].extra_tick run data modify storage rhythm_axe:maps.editor editing.temp.extra_tick set from storage rhythm_axe:prop resume_points[$(ref)].extra_tick
$execute if data storage rhythm_axe:prop resume_points[$(ref)].compensation_ticks run data modify storage rhythm_axe:maps.editor editing.temp.compensation_ticks set from storage rhythm_axe:prop resume_points[$(ref)].compensation_ticks
$execute if data storage rhythm_axe:prop resume_points[$(ref)].duration_ms run data modify storage rhythm_axe:maps.editor editing.temp.duration_ms set from storage rhythm_axe:prop resume_points[$(ref)].duration_ms
