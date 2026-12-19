# main cycle：每刻一链（#time = 谱面刻 − 3408）
#
# 每刻顺序：① 已存在的载体发光 ② 前进 1 格 ③ 计龄 / 超 32 刻自杀 ④ 按闸门发新的一组 ⑤ 调度下一刻或收场
# ★ 新的一组在「最后」发：这样本刻刚出生的载体本刻不发光，下一刻才从 z=27 开始发
#   ⇒ 第一个和最后一个载体的可见窗口都是整 32 刻，4656 那一发正好寿终，一帧不多一帧不少

scoreboard players add #time mobilys_particles 1

# ① 发光（z 方向 0.3 的散布 + 每刻 −1 的前进速度 ⇒ 看起来是一条拉长的粒子流）
#   count 6 × 稳态 8 个载体 = 每刻约 48 粒子；想更密/更淡就只调这个 6（谱面规范：mspt 别超 25）
execute as @e[type=minecraft:marker,tag=mobilys_particles] at @s run particle wax_on ~ ~ ~ 0.01 0.01 0.3 0.01 6

# ② 前进（必须 execute as/at；裸 tp 的相对坐标会以命令源为基准，不是实体自身）
execute as @e[type=minecraft:marker,tag=mobilys_particles] at @s run tp @s ~ ~ ~-1

# ③ 计龄与回收：32 刻寿命 = 从 z=28.5 飞到 z=-3.5（玩家出生在 z=-1.5，会从身边穿过）
scoreboard players add @e[type=minecraft:marker,tag=mobilys_particles] mobilys_particles 1
kill @e[type=minecraft:marker,tag=mobilys_particles,scores={mobilys_particles=32..}]

# ④ 生成闸门：每 8 刻发一组 + 开关为开 + 还没到「停止生成」刻（1216 = 4656 − 32，且是 8 的整数倍）
#    #time 1216 是本段最后一次生成，它飞到 #time=1248（谱面 4656）刚好寿终
#    ★ 改 #every 时必须让它能整除 1216，否则最后一次生成会挪到 1216 之前，尾部留下空窗
scoreboard players operation #p mobilys_particles = #time mobilys_particles
scoreboard players operation #p mobilys_particles %= #every mobilys_particles
execute if data storage rhythm_axe:mobilys_particles {gen:1b} if score #p mobilys_particles matches 0 if score #time mobilys_particles matches ..1216 run function rhythm_axe:maps/mobilys/mobilys_particles_spawn

# ⑤ 循环控制（#time=1248 ⇒ 谱面第 4656 刻收场）
execute if score #time mobilys_particles matches ..1247 run schedule function rhythm_axe:maps/mobilys/mobilys_particles_maincycle 1t
execute if score #time mobilys_particles matches 1248.. run function rhythm_axe:maps/mobilys/mobilys_particles_end