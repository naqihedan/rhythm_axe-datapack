# 数据包【💾导入成绩】按钮（11906）的入口
#
# 只需要一行：mod 会打开**自己的界面**（ImportScreen），后面的扫描/勾选/写回全在界面里完成。
# 原版 dialog 已被弃用（正文不能滚动、无复选框组、无输入框、按钮数量受限）。
#
# 权限说明：仅管理员（权限等级 ≥ 3）可导入存档。数据包这里先挡一次（给出明确提示、不弹界面），
#   mod 侧（/rhythm_axe_mod import 与界面网络包）也会再判一次，防止绕过。
function rhythm_axe:utilization/check_admin
execute unless score #is_admin menu matches 1 run return run tellraw @s [{"text":"[导入成绩] ","color":"gold"},{"text":"只有管理员可以导入存档","color":"red"}]
execute if entity @s[type=player] run rhythm_axe_mod import