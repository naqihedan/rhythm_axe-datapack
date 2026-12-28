data modify storage rhythm_axe:gradient stops set from storage rhythm_axe:title_editor draft.stops
execute unless function rhythm_axe:utilization/gradient/prepare run return run function rhythm_axe:editor/menu/dialog/title/gradient_error
data modify storage rhythm_axe:title_editor draft.stops set from storage rhythm_axe:gradient ordered
return 1
