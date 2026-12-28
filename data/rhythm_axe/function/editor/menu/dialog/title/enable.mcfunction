data remove storage rhythm_axe:title_editor first
data modify storage rhythm_axe:title_editor first set string storage rhythm_axe:title_editor draft.text 0 1
execute if data storage rhythm_axe:title_editor {first:"{"} run return run function rhythm_axe:editor/menu/dialog/title/json_error
execute if data storage rhythm_axe:title_editor {first:"["} run return run function rhythm_axe:editor/menu/dialog/title/json_error
execute if data storage rhythm_axe:title_editor {first:'"'} run return run function rhythm_axe:editor/menu/dialog/title/json_error
function rhythm_axe:editor/menu/dialog/title/show_gradient
