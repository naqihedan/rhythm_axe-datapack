#arg:index,number
$data modify storage rhythm_axe:title_editor pick.index set value $(index)
$data modify storage rhythm_axe:title_editor pick.number set value $(number)
$data modify storage rhythm_axe:title_editor pick.position set from storage rhythm_axe:title_editor draft.stops[$(index)].position
function rhythm_axe:editor/menu/dialog/title/pick_button with storage rhythm_axe:title_editor pick
$data modify storage rhythm_axe:title_editor dialog.actions[-1].label.extra[0].text set from storage rhythm_axe:title_editor draft.stops[$(index)].color
$execute if score #title_swatch editor matches 1 run data modify storage rhythm_axe:title_editor dialog.actions[-1].label.extra[0].color set from storage rhythm_axe:title_editor draft.stops[$(index)].color
