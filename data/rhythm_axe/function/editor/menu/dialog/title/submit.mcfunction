#arg:form
execute unless function rhythm_axe:editor/menu/dialog/title/guard run return run tellraw @s {text:"标题编辑窗口已失效，请从谱面设置重新打开。",color:"red"}
# 宏传入整个复合标签，避免把标题再次拼接成命令。
$data modify storage rhythm_axe:title_editor submitted set value $(form)
execute store result score #title_submitted editor run data get storage rhythm_axe:title_editor submitted.session
execute unless score #title_submitted editor = #title_session editor run return fail
execute if data storage rhythm_axe:title_editor submitted{op:'cancel'} run return run function rhythm_axe:editor/menu/dialog/title/cancel
execute if data storage rhythm_axe:title_editor submitted{op:'pick'} run return run function rhythm_axe:editor/menu/dialog/title/remove_chosen
execute if data storage rhythm_axe:title_editor submitted.text run data modify storage rhythm_axe:title_editor draft.text set from storage rhythm_axe:title_editor submitted.text
execute if data storage rhythm_axe:title_editor submitted.stops[1] unless data storage rhythm_axe:title_editor submitted.stops[5] run data modify storage rhythm_axe:title_editor draft.stops set from storage rhythm_axe:title_editor submitted.stops
data remove storage rhythm_axe:title_editor draft.error
data remove storage rhythm_axe:title_editor draft.preview
data remove storage rhythm_axe:title_editor draft.bar
execute if data storage rhythm_axe:title_editor submitted{op:'enable'} run return run function rhythm_axe:editor/menu/dialog/title/enable
execute if data storage rhythm_axe:title_editor submitted{op:'plain'} run return run function rhythm_axe:editor/menu/dialog/title/apply_plain
execute if data storage rhythm_axe:title_editor submitted{op:'back'} run return run function rhythm_axe:editor/menu/dialog/title/show_plain
execute if data storage rhythm_axe:title_editor submitted{op:'preview'} run return run function rhythm_axe:editor/menu/dialog/title/preview
execute if data storage rhythm_axe:title_editor submitted{op:'apply'} run return run function rhythm_axe:editor/menu/dialog/title/apply_gradient
execute if data storage rhythm_axe:title_editor submitted{op:'add'} run return run function rhythm_axe:editor/menu/dialog/title/add
execute if data storage rhythm_axe:title_editor submitted{op:'reverse'} run return run function rhythm_axe:editor/menu/dialog/title/reverse
execute if data storage rhythm_axe:title_editor submitted{op:'remove'} run return run function rhythm_axe:editor/menu/dialog/title/show_remove
execute if data storage rhythm_axe:title_editor submitted{op:'keep'} run return run function rhythm_axe:editor/menu/dialog/title/show_gradient
return fail
