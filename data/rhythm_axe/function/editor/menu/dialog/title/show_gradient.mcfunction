function rhythm_axe:editor/menu/dialog/title/dialog_base
data modify storage rhythm_axe:title_editor dialog.title set value {text:"编辑渐变标题"}
data modify storage rhythm_axe:title_editor dialog.body append value {type:"minecraft:plain_message",width:280,contents:{text:"色号支持 RGB 和 RRGGBB，可带 #。调整后点击「预览渐变」。"}}
execute if data storage rhythm_axe:title_editor draft.preview run function rhythm_axe:editor/menu/dialog/title/dialog_preview
execute if data storage rhythm_axe:title_editor draft.error run function rhythm_axe:editor/menu/dialog/title/dialog_error
function rhythm_axe:editor/menu/dialog/title/title_input
execute if data storage rhythm_axe:title_editor draft.stops[0] run function rhythm_axe:editor/menu/dialog/title/stop_input {index:0,number:1}
execute if data storage rhythm_axe:title_editor draft.stops[1] run function rhythm_axe:editor/menu/dialog/title/stop_input {index:1,number:2}
execute if data storage rhythm_axe:title_editor draft.stops[2] run function rhythm_axe:editor/menu/dialog/title/stop_input {index:2,number:3}
execute if data storage rhythm_axe:title_editor draft.stops[3] run function rhythm_axe:editor/menu/dialog/title/stop_input {index:3,number:4}
execute if data storage rhythm_axe:title_editor draft.stops[4] run function rhythm_axe:editor/menu/dialog/title/stop_input {index:4,number:5}
function rhythm_axe:editor/menu/dialog/title/form_fields
data modify storage rhythm_axe:title_editor button set value {label:{text:"预览渐变"},op:"preview"}
function rhythm_axe:editor/menu/dialog/title/add_button with storage rhythm_axe:title_editor button
data modify storage rhythm_axe:title_editor button set value {label:{text:"反转渐变"},op:"reverse"}
function rhythm_axe:editor/menu/dialog/title/add_button with storage rhythm_axe:title_editor button
execute unless data storage rhythm_axe:title_editor draft.stops[4] run function rhythm_axe:editor/menu/dialog/title/add_action
execute if data storage rhythm_axe:title_editor draft.stops[2] run function rhythm_axe:editor/menu/dialog/title/remove_action
data modify storage rhythm_axe:title_editor button set value {label:{text:"确认"},op:"apply"}
function rhythm_axe:editor/menu/dialog/title/add_button with storage rhythm_axe:title_editor button
data modify storage rhythm_axe:title_editor button set value {label:{text:"关闭渐变"},op:"back"}
function rhythm_axe:editor/menu/dialog/title/add_button with storage rhythm_axe:title_editor button
function rhythm_axe:utilization/dialog_show_inline with storage rhythm_axe:title_editor
