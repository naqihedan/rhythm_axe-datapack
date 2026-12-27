# 管理员判定：把 @s 是否管理员写进 #is_admin menu（1 = 管理员，0 = 普通玩家）
# 判定由 mod 内部命令 `/rhythm_axe_mod admin` 完成（权限等级 ≥ ADMINS 返回 1，否则 0，不刷聊天）。
# 先清零：mod 未安装时命令失败，若不清零会残留上一次（可能是 1）的结果。
scoreboard players set #is_admin menu 0
execute store result score #is_admin menu run rhythm_axe_mod admin