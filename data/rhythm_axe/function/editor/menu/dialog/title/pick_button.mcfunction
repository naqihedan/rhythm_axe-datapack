#arg:index,number,position,session
$data modify storage rhythm_axe:title_editor dialog.actions append value {label:{text:"节点 $(number) ",extra:[{text:""},{text:" · $(position)%"}]},action:{type:"run_command",command:"/function rhythm_axe:editor/menu/dialog/title/submit {form:{session:$(session),op:pick,index:$(index)}}"}}
