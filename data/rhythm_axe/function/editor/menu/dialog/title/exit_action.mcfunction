#arg:session
$data modify storage rhythm_axe:title_editor dialog.exit_action set value {label:{text:"取消"},action:{type:"run_command",command:"/function rhythm_axe:editor/menu/dialog/title/submit {form:{session:$(session),op:cancel}}"}}
