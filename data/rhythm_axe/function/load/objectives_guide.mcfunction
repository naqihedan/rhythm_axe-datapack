# load/objectives_guide：计分板注册 —— 音符间引导线两端 id / 坐标 / 颜色 / 时间参数
# 音符间引导线两端音符 id（引导线展示实体存储：note_guide_a = 前一个、note_guide_b = 当前；清除配对用）
scoreboard objectives add note_guide_a dummy
scoreboard objectives add note_guide_b dummy
scoreboard objectives add note_guide_x dummy
scoreboard objectives add note_guide_y dummy
scoreboard objectives add note_guide_z dummy
# 引导线颜色（1~16 = 对应染色玻璃；0 / 缺省 = 默认青色）★ 2026-10-07
scoreboard objectives add note_guide_color dummy
# 当前音符（B）出生点（×100；B 未出生时引导线连此点）
scoreboard objectives add note_guide_sx dummy
scoreboard objectives add note_guide_sy dummy
scoreboard objectives add note_guide_sz dummy
# 引导线时间参数（note_guide_tp = 前一个音符判定时刻、note_guide_n = 两音符判定时刻差）
scoreboard objectives add note_guide_tp dummy
scoreboard objectives add note_guide_n dummy
# 引导线实体自身 Pos 锚点（×100）：transformation.translation 写「世界中点 − 锚点」。
# ★ 引导线 Pos 必须落在它自己（=玩家附近）身上：展示实体只有被客户端【追踪】才会更新，
#   停在世界原点的实体即使区块【强加载】也不会更新（2026-09-21 起锚在 A 端判定位置）。
scoreboard objectives add note_guide_px dummy
scoreboard objectives add note_guide_py dummy
scoreboard objectives add note_guide_pz dummy
# 音符判定时刻（每个音符展示实体/交互实体存储自己的 data.time；引导线用）
scoreboard objectives add note_time dummy
# 音符实体配对用（展示实体与交互实体各存自己的 note_id）
scoreboard objectives add note_id dummy
scoreboard objectives add note_type dummy
