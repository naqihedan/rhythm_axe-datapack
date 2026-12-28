data modify storage rhythm_axe:title_editor dialog.inputs append value {type:"minecraft:text",key:"title_value",label:{text:"谱面标题"},width:280,max_length:128}
data modify storage rhythm_axe:title_editor dialog.inputs[0].initial set from storage rhythm_axe:title_editor draft.text
