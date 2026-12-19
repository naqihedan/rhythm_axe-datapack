#arg:id
data modify storage rhythm_axe:rating_tmp keys set value []
$data modify storage rhythm_axe:rating_tmp keys set from storage rhythm_axe:scores_index "$(id)"
execute if data storage rhythm_axe:rating_tmp keys[0] run function rhythm_axe:rating/players
