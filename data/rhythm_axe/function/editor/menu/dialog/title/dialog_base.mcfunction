# after_action=none 让无效指令保留屏幕上的输入。有效提交由数据包切换或关闭窗口。
data modify storage rhythm_axe:title_editor dialog set value {type:"minecraft:multi_action",title:{text:"编辑谱面标题"},columns:2,pause:false,can_close_with_escape:true,after_action:"none",body:[],inputs:[],actions:[]}
data modify storage rhythm_axe:title_editor button.session set from storage rhythm_axe:title_editor draft.session
function rhythm_axe:editor/menu/dialog/title/exit_action with storage rhythm_axe:title_editor button
