execute unless function rhythm_axe:editor/menu/dialog/title/render run return run function rhythm_axe:editor/menu/dialog/title/show_gradient
data modify storage rhythm_axe:maps.editor panel_temp.title set from storage rhythm_axe:gradient result
data modify storage rhythm_axe:maps.editor panel_temp.title_gradient set value {}
data modify storage rhythm_axe:maps.editor panel_temp.title_gradient.text set from storage rhythm_axe:title_editor draft.text
data modify storage rhythm_axe:maps.editor panel_temp.title_gradient.stops set from storage rhythm_axe:title_editor draft.stops
data modify storage rhythm_axe:maps.editor feedback set value "已修改渐变标题（保存设置后生效）"
function rhythm_axe:editor/menu/dialog/title/finish
