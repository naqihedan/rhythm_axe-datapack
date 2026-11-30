# 导入写回后刷新排行榜页
#   lb_mapid 是**全局共享**的（所有人看同一张谱面），所以取一次 prop.mapid 即可
#   过滤与 sync_lb 一致：只在「正在看排行榜 + 不在编辑器 + 不在游玩」的人那里重绘
data remove storage rhythm_axe:prop mapid
data modify storage rhythm_axe:prop mapid set from storage rhythm_axe:map_list lb_mapid
execute if data storage rhythm_axe:prop mapid as @a[tag=lb_view,tag=!editor_active,team=!player] run function rhythm_axe:map_list/maps/leaderboard with storage rhythm_axe:prop
data remove storage rhythm_axe:prop mapid
