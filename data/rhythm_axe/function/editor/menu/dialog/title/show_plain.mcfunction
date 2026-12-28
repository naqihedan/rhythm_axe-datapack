function rhythm_axe:editor/menu/dialog/title/dialog_base
data modify storage rhythm_axe:title_editor dialog.body append value {type:"minecraft:plain_message",width:280,contents:{text:"可直接输入标题或 JSON 文本组件。点击「启用渐变」设置颜色。"}}
execute if data storage rhythm_axe:title_editor draft.error run function rhythm_axe:editor/menu/dialog/title/dialog_error
function rhythm_axe:editor/menu/dialog/title/title_input
data modify storage rhythm_axe:title_editor fields set value ",text:'\u0024(title_value)'"
data modify storage rhythm_axe:title_editor button set value {label:{text:"确认"},op:"plain"}
function rhythm_axe:editor/menu/dialog/title/add_button with storage rhythm_axe:title_editor button
data modify storage rhythm_axe:title_editor button set value {label:{text:"启用渐变"},op:"enable"}
function rhythm_axe:editor/menu/dialog/title/add_button with storage rhythm_axe:title_editor button
function rhythm_axe:utilization/dialog_show_inline with storage rhythm_axe:title_editor
