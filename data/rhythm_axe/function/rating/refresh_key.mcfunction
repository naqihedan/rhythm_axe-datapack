#arg:key
# 用缓存刷新 @s 的 Rating 显示；缓存不存在（新玩家 / 刚导入）才现场重算
$execute unless data storage rhythm_axe:rating players."$(key)" run function rhythm_axe:rating/build
$function rhythm_axe:rating/tab with storage rhythm_axe:rating players."$(key)"