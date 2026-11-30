# 【已弃用】原版对话框的回调。现在导入界面由 mod 自绘（ImportScreen），
# 按钮不再走 menu_click trigger ⇒ 这里保留 11994 仅作旧版对话框缓存的兜底。
# 新流程见 map_list/import/ask（调 /rhythm_axe_mod import 打开界面）。

execute if score #menu_value menu matches 11994 run data remove storage rhythm_axe:map_list import_owner
execute if score #menu_value menu matches 11994 run dialog clear @s