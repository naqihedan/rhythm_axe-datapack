# 操作行三个按钮的统一入口（#sel_act = 1 游玩 / 2 编辑 / 3 排行榜）
# 作用对象 = **全局选中**的谱面（rhythm_axe:map_list.sel，字符串 mapid）；没选中 → 提示后什么都不做
# 选中项失效（谱面已删/改名）→ sel/validate 清掉 sel + 停预览 + 提示，这里重绘总表后返回（不再往下执行）
# 之后的「谱面还在不在」交给既有入口兜底（start_of_game 会提示找不到谱面、map_list/maps/edit 有自己的守卫）
execute unless data storage rhythm_axe:map_list sel run tellraw @s [{"text":"[大厅] ","color":"gold"},{"text":"先在上面的列表里点 ▶ 选中一张谱面","color":"gray"}]
execute unless data storage rhythm_axe:map_list sel run return fail
data remove storage rhythm_axe:prop mapid
data modify storage rhythm_axe:prop mapid set from storage rhythm_axe:map_list sel
# ▶ 选中项存在性守卫：失效（返回 0）→ 重绘总表 + 清临时键 + 返回（按未选中状态渲染：游玩/编辑/排行榜变灰）
scoreboard players set #sel_ok menu 0
execute store result score #sel_ok menu run function rhythm_axe:map_list/sel/validate with storage rhythm_axe:prop
execute if score #sel_ok menu matches 0 run function rhythm_axe:map_list/sync_list
execute if score #sel_ok menu matches 0 run data remove storage rhythm_axe:prop mapid
execute if score #sel_ok menu matches 0 run return 0
execute if score #sel_act menu matches 1 run function rhythm_axe:map_list/maps/play with storage rhythm_axe:prop
execute if score #sel_act menu matches 2 run function rhythm_axe:map_list/maps/edit with storage rhythm_axe:prop
# 排行榜是共享页：打开/刷新要同步给所有“正在看排行榜”的人（见 map_list/sync_lb）
execute if score #sel_act menu matches 3 run function rhythm_axe:map_list/sync_lb
data remove storage rhythm_axe:prop mapid