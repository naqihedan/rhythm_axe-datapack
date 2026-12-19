# load/ui_cleanup：临时 UI 清理 —— 大厅 / 房间页 / 曲目预览 / 共享大厅视图标记
# 大厅（谱面总表）是聊天栏面板级的临时 UI：reload 后清掉（聊天栏旧按钮失效、不再响应）
data remove storage rhythm_axe:map_list open
# 房间页（菜单系统页面 21）同属临时 UI：状态一起清
data remove storage rhythm_axe:map_list room_mapid
# 菜单页码按玩家存 menu_page 计分项（tag 与计分项都不会因 reload 自动消失，这里一并清）
scoreboard players reset * menu_page
# 设置面板页码同理（options_page；页面 22）
scoreboard players reset * options_page
data remove storage rhythm_axe:map_list panel
data remove storage rhythm_axe:map_list page
# ★ 2026-10-01 曲目预览与「编辑成绩」开关：预览不该跨 reload 活着；[x] 按「默认隐藏」复位
#   （选中项 map_list.sel 保留 —— 那是"我上次在看哪张"，跨 reload 留着更顺手；失效时按钮会提示找不到谱面）
data remove storage rhythm_axe:map_list prev
data remove storage rhythm_axe:map_list lb_edit
# ★ 2026-10-01 共享大厅的视图标记（谁正在看总表/排行榜）：菜单是临时 UI，reload 后全部清掉
#   ml_self 是同步过程中的临时排除标记，万一 reload 卡在中间会永久卡住一个人，也一并清
tag @a remove maplist_view
tag @a remove lb_view
tag @a remove ml_self
