# 谱面总表操作行【＋新建谱面】（值 11904）：弹选择对话框（新建空白谱面 / 从 osz 导入）。
# ★ 2026-10-01 新增。菜单系统（页面 19）固定值，同步 4 处：本函数（发射点由 list_open 渲染）
#   · rhythm_axe:menu/consume          号段 11901..11909
#   · map_list/panel/panel19           守卫白名单 11901..11909
#   · map_list/panel/panel19           分支 11904 → 本文件（11905 = 【⚙️设置】，2026-10-14 加入同段）
#   · map_list/maps/list_open          操作行 tellraw 里的按钮
# 选择框 map_new_choose（multi_action，不用 dialog_list —— 它只能挂别的 dialog，挂不了命令）：
#   【新建空白谱面】 → show_dialog rhythm_axe:map_new（填 id → map_list/maps/new_submit）
#   【从 osz 导入】   → run_command /osu_import（客户端命令，直接打开 osu! 导入界面）
# ⚠️ 新增 dialog 文件后**必须重启世界**才会加载（/reload 不重扫 dialog 注册表）。
#
# 权限：仅管理员（权限等级 ≥ 3）可新建谱面 / 导入 osz。判定见 utilization/check_admin。
function rhythm_axe:utilization/check_admin
execute unless score #is_admin menu matches 1 run return run tellraw @s [{"text":"[谱面总表] ","color":"gold"},{"text":"只有管理员可以新建谱面","color":"red"}]
dialog show @s rhythm_axe:map_new_choose