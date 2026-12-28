execute unless function rhythm_axe:editor/menu/dialog/title/prepare run return fail
data modify storage rhythm_axe:gradient text set from storage rhythm_axe:title_editor draft.text
execute unless function rhythm_axe:utilization/gradient/render run return run function rhythm_axe:editor/menu/dialog/title/gradient_error
return 1
