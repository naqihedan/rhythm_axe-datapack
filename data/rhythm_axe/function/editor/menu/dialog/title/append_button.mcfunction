#arg:op,fields,session
# 按钮标题通过 NBT 拷贝，避免把包含色号等内容的标签插进宏字符串。
$data modify storage rhythm_axe:title_editor dialog.actions append value {label:"",action:{type:"dynamic/run_command",template:"function rhythm_axe:editor/menu/dialog/title/submit {form:{session:$(session),op:$(op)$(fields)}}"}}
data modify storage rhythm_axe:title_editor dialog.actions[-1].label set from storage rhythm_axe:title_editor button.label
