execute unless data storage rhythm_axe:title_editor draft.text run return fail
data modify storage rhythm_axe:maps.editor panel_temp.title set from storage rhythm_axe:title_editor draft.text
data remove storage rhythm_axe:maps.editor panel_temp.title_gradient
data modify storage rhythm_axe:maps.editor feedback set value "已修改谱面标题（保存设置后生效）"
function rhythm_axe:editor/menu/dialog/title/finish
