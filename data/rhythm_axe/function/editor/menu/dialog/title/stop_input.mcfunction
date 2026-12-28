#arg:index,number
$data modify storage rhythm_axe:title_editor dialog.inputs append value {type:"minecraft:text",key:"color$(index)",label:{text:"颜色 $(number)"},width:280,max_length:12}
$data modify storage rhythm_axe:title_editor dialog.inputs[-1].initial set from storage rhythm_axe:title_editor draft.stops[$(index)].color
$data modify storage rhythm_axe:title_editor dialog.inputs append value {type:"minecraft:number_range",key:"position$(index)",label:{text:"节点 $(number) 位置（%）"},width:280,start:0,end:100,step:1}
$data modify storage rhythm_axe:title_editor dialog.inputs[-1].initial set from storage rhythm_axe:title_editor draft.stops[$(index)].position
