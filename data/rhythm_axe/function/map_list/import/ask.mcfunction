# 数据包【💾导入成绩】按钮（11906）的入口
#
# 只需要一行：mod 会打开**自己的界面**（ImportScreen），后面的扫描/勾选/写回全在界面里完成。
# 原版 dialog 已被弃用（正文不能滚动、无复选框组、无输入框、按钮数量受限）。
#
# 权限说明：/rhythm_axe_mod import 是权限 0 —— 对话框/界面按钮以玩家权限执行，
#   非 OP 玩家也必须能完成整个流程。
execute if entity @s[type=player] run rhythm_axe_mod import