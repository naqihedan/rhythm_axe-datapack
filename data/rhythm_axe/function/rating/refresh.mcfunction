# 结算后刷新 @s 的 Rating 显示（侧边栏 list 显示值与 numberformat）。
# 只读缓存 players.<key>；缓存缺失才现场重算（正常路径缓存已在 rating/after → build 时更新）。
function rhythm_axe:rating/identify
function rhythm_axe:rating/refresh_key with storage rhythm_axe:rating_tmp ctx