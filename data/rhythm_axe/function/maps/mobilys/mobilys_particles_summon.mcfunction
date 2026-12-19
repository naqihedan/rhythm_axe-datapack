# 宏：真正 summon 两个载体（由 spawn 传入 py1 / py2 高度）
# 用 marker 而不是 armor_stand：无碰撞箱、不可见、不参与玩家交互
# ★ 实测：marker 的 x / z 会被对齐到方块中心（floor+0.5），y 不变
#   ⇒ 起点直接写 x=1.5 / -4.5、z=28.5（都在格心上），之后每刻 −1 正好一格格心移动，不会有 0.5 格跳变
#   （两堵侧墙在 x=-6 / x=2，0.5 与 -4.5 各距墙 1.5 格，左右完全对称）
#arg: py1, py2
$summon minecraft:marker 1.5 $(py1) 28.5 {Tags:["mobilys_particles"]}
$summon minecraft:marker -4.5 $(py2) 28.5 {Tags:["mobilys_particles"]}