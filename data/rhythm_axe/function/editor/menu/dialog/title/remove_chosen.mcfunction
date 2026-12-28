execute unless data storage rhythm_axe:title_editor draft.stops[2] run return run function rhythm_axe:editor/menu/dialog/title/show_gradient
execute store result score #title_remove editor run data get storage rhythm_axe:title_editor submitted.index
execute unless score #title_remove editor matches 0..4 run return fail
function rhythm_axe:editor/menu/dialog/title/remove_stop with storage rhythm_axe:title_editor submitted
function rhythm_axe:editor/menu/dialog/title/show_gradient
