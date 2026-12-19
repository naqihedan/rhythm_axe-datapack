# ========== mobilys 粒子（入口 · 谱面第 3408 刻触发）==========
# 文件名数字 = 谱面里的事件触发刻数。整段 3408 → 4656 刻（1248 刻 ≈ 43.3s @ 28.8tps）。
#
# 内容：两堵侧墙（x=0.5 / x=-4.5，各距墙 1.5 格；侧墙在 x=-6 / x=2）从 z=28.5 每刻 −1 向玩家方向飞出一条粒子流，
#       每 8 刻发一组（左右各 1 个载体），单个载体寿命 32 刻 ⇒ 终点 z=-3.5（会从玩家身边穿过）。
#       高度取自 16 条固定表，左右两表错开；同侧同时只有 4 个载体，高度互不相同（见 spawn）。
#
# 时间轴（谱面刻 → 需要接的事件）：
#   3408      本文件（入口）：init → 立发第一组 → 启动每刻驱动链
#   3781      mobilys_particles_gen_off   暂停生成
#   3816      mobilys_particles_gen_on    继续生成
#   4008      mobilys_particles_gen_off   暂停生成
#   4074      mobilys_particles_gen_on    继续生成
#   4248      mobilys_particles_gen_off   暂停生成
#   4476      mobilys_particles_gen_on    继续生成
#   4624      无需事件：驱动链到 #time=1216 自动停发（= 4656 − 32，最后一发正好在 4656 寿终）
#   4656      无需事件：驱动链到 #time=1248 自动收场（kill 全部载体 / 清调度 / remove 计分板）
#
# ★ 暂停只停「生成」：已在飞的载体继续飞完 32 刻寿命，所以暂停段会自然淡出，不会僵在半空。
# ★ 可重复执行（谱面规范第 4 条：进度条拖动会在持续期内重复触发）：
#   init 清调度 / 清载体 / 复位计分板 ⇒ 重复触发 = 从头重跑，不叠加、不双倍速率。
# ★ 载体用 minecraft:marker：无碰撞箱、不可见、不参与玩家交互（armor_stand 会挡判定箱/掉方块的麻烦）
# 【手动试一次】/function rhythm_axe:maps/mobilys/mobilys_particles3408
# 【立刻收掉】  /function rhythm_axe:maps/mobilys/mobilys_particles_end

# init（同时自愈上一轮被打断的残留）
scoreboard objectives add mobilys_particles dummy
scoreboard players set #time mobilys_particles 0
scoreboard players set #wave mobilys_particles 0
# 常量：8 = 每几刻发一组；16 = 高度表长度；7 = 与 16 互质的步长；170 / 300 = y 的 0.001 单位系数
scoreboard players set #every mobilys_particles 8
scoreboard players set #seven mobilys_particles 7
scoreboard players set #sixteen mobilys_particles 16
scoreboard players set #c170 mobilys_particles 170
scoreboard players set #c300 mobilys_particles 300
# 生成开关放 storage 而不是计分板：3781/3816 这些开关事件即使先于 3408 被触发也不会报「未知计分板」
data modify storage rhythm_axe:mobilys_particles gen set value 1b
kill @e[type=minecraft:marker,tag=mobilys_particles]
schedule clear rhythm_axe:maps/mobilys/mobilys_particles_maincycle

# 立发第一组（#time=0 这一组由入口负责，之后交给驱动链的「每 8 刻」闸门）
function rhythm_axe:maps/mobilys/mobilys_particles_spawn

# main：★ 用 schedule 而不是直接调用 —— maincycle 顶部要 +1，
#   直接调会在 3408 这刻就把 #time 推到 1，之后 #time = 谱面刻 − 3407，整段晚一刻收场
#   改成 1t 后恒有 #time = 谱面刻 − 3408（#time=1248 ⇒ 谱面第 4656 刻收场）
schedule function rhythm_axe:maps/mobilys/mobilys_particles_maincycle 1t