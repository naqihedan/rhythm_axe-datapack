# 旧窗口和另一个玩家的提交不能修改当前谱面。
execute unless entity @s[tag=editor_active] run return fail
execute unless data storage rhythm_axe:maps.editor {current_panel:2} run return fail
execute unless data storage rhythm_axe:maps.editor panel_temp.title run return fail
execute unless data storage rhythm_axe:title_editor draft.owner run return fail
data modify storage rhythm_axe:title_editor owner_check set from storage rhythm_axe:title_editor draft.owner
execute store success score #title_other_owner editor run data modify storage rhythm_axe:title_editor owner_check set from entity @s UUID
execute if score #title_other_owner editor matches 1 run return fail
return 1
