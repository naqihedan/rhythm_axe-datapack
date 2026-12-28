execute unless data storage rhythm_axe:title_editor draft.stops[2] run return run function rhythm_axe:editor/menu/dialog/title/show_gradient
# 节点合法时用规范化的颜色和顺序。无效节点也可以直接移除。
scoreboard players set #title_swatch editor 0
execute store success score #title_swatch editor run function rhythm_axe:editor/menu/dialog/title/prepare
data remove storage rhythm_axe:title_editor draft.error
function rhythm_axe:editor/menu/dialog/title/dialog_base
data modify storage rhythm_axe:title_editor dialog.title set value {text:"选择要移除的颜色节点"}
data modify storage rhythm_axe:title_editor pick.session set from storage rhythm_axe:title_editor draft.session
function rhythm_axe:editor/menu/dialog/title/pick_exit with storage rhythm_axe:title_editor pick
execute if data storage rhythm_axe:title_editor draft.stops[0] run function rhythm_axe:editor/menu/dialog/title/remove_option {index:0,number:1}
execute if data storage rhythm_axe:title_editor draft.stops[1] run function rhythm_axe:editor/menu/dialog/title/remove_option {index:1,number:2}
execute if data storage rhythm_axe:title_editor draft.stops[2] run function rhythm_axe:editor/menu/dialog/title/remove_option {index:2,number:3}
execute if data storage rhythm_axe:title_editor draft.stops[3] run function rhythm_axe:editor/menu/dialog/title/remove_option {index:3,number:4}
execute if data storage rhythm_axe:title_editor draft.stops[4] run function rhythm_axe:editor/menu/dialog/title/remove_option {index:4,number:5}
function rhythm_axe:utilization/dialog_show_inline with storage rhythm_axe:title_editor
