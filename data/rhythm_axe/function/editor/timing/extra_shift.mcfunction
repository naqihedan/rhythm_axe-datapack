# 同步缩放已完成时，让 Mod 从操作前的原始判定刻换算，避免二次取整。
data remove storage rhythm_axe:maps.editor sync_notes
data remove storage rhythm_axe:maps.editor sync_events
execute if data storage rhythm_axe:maps.editor rescale.active if score editor_scale_time options matches 1 run data modify storage rhythm_axe:maps.editor sync_notes set value 1b
execute if data storage rhythm_axe:maps.editor rescale.active if score editor_scale_event options matches 1 run data modify storage rhythm_axe:maps.editor sync_events set value 1b
execute store result score #anchor_ok editor run rhythm_axe_mod timing shift
data remove storage rhythm_axe:maps.editor sync_notes
data remove storage rhythm_axe:maps.editor sync_events
execute if score #anchor_ok editor matches 1 unless data storage rhythm_axe:maps.editor rescale.active run schedule function rhythm_axe:editor/timing/rescale/refresh_next 1t
