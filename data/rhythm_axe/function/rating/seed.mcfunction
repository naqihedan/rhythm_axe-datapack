#arg:id,constant
$data modify storage rhythm_axe:maps.$(id) rating_constant set value $(constant)
$execute if data storage rhythm_axe:maps.editor {mapid:"$(id)"} run data modify storage rhythm_axe:maps.editor history[].rating_constant set value $(constant)
$execute if data storage rhythm_axe:maps.editor {mapid:"$(id)",current_panel:2} run data modify storage rhythm_axe:maps.editor panel_temp.rating_constant set value $(constant)
