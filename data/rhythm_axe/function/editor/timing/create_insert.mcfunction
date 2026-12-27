#arg:cursor,insert_index,new_time,bpm,bpb,tpb,judgement_scale
# 在 insert_index 处插入新时间点
$execute if data storage rhythm_axe:maps.editor editing.is_new run return run data modify storage rhythm_axe:maps.editor history[$(cursor)].timing_points insert $(insert_index) from storage rhythm_axe:maps.editor editing.temp
$data modify storage rhythm_axe:maps.editor history[$(cursor)].timing_points insert $(insert_index) value {\
    time:$(new_time),\
    bpm:$(bpm),\
    bpb:$(bpb),\
    tpb:$(tpb),\
    judgement_scale:$(judgement_scale)\
}
