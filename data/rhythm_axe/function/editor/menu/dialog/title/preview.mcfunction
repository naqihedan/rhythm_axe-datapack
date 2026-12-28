execute unless function rhythm_axe:editor/menu/dialog/title/render run return run function rhythm_axe:editor/menu/dialog/title/show_gradient
data modify storage rhythm_axe:title_editor draft.preview set from storage rhythm_axe:gradient result
# 色带单独采样，短标题也能显示完整的色彩分布。
data modify storage rhythm_axe:gradient text set value "████████████████████████"
function rhythm_axe:utilization/gradient/render
data modify storage rhythm_axe:title_editor draft.bar set from storage rhythm_axe:gradient result
function rhythm_axe:editor/menu/dialog/title/show_gradient
