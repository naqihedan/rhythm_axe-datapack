# load/objectives_note_motion：计分板注册 —— 混凝土移动参数 / Pos 快照 / 位置历史环 / 线性插值 / 分段 / 扫掠
# 混凝土长条移动参数（展示实体存储；交互实体 note_c_m 仅保留信息，出窗已改用 -note_c_dur。M2-F：concrete_move 每 tick 驱动）
#   note_c_sx/sy/sz = 起始偏移×100；note_c_lt = note_base_life；note_c_m = duration（尾开始移动时刻）；note_c_dist = |start_pos|×100
scoreboard objectives add note_c_sx dummy
scoreboard objectives add note_c_sy dummy
scoreboard objectives add note_c_sz dummy
scoreboard objectives add note_c_lt dummy
scoreboard objectives add note_c_m dummy
scoreboard objectives add note_c_dist dummy
scoreboard objectives add note_c_size dummy
# ★ 阶段A（性能轮）：展示实体 Pos/scale 快照（move 读计分板替代 data get entity）
scoreboard objectives add note_base_x dummy
scoreboard objectives add note_base_y dummy
scoreboard objectives add note_base_z dummy
scoreboard objectives add note_half_size dummy
scoreboard objectives add note_cur_tz dummy
# ★ 2026-09-26 判定延迟补偿：交互实体的「位置历史环」（×100）——
#   note_vis0 = 当前刻视觉位置（= 判定箱当前位置）、note_vis1 = 再往前 1 刻 … note_vis4 = 再往前 4 刻
#   非线性音符（anim_power≠1）没有闭式反解，只能存真实历史；维护见 active_note/vis_ring_next
#   （线性音符走 move_self 的闭式公式，不用这组）
scoreboard objectives add note_vis0_x dummy
scoreboard objectives add note_vis0_y dummy
scoreboard objectives add note_vis0_z dummy
scoreboard objectives add note_vis1_x dummy
scoreboard objectives add note_vis1_y dummy
scoreboard objectives add note_vis1_z dummy
scoreboard objectives add note_vis2_x dummy
scoreboard objectives add note_vis2_y dummy
scoreboard objectives add note_vis2_z dummy
scoreboard objectives add note_vis3_x dummy
scoreboard objectives add note_vis3_y dummy
scoreboard objectives add note_vis3_z dummy
scoreboard objectives add note_vis4_x dummy
scoreboard objectives add note_vis4_y dummy
scoreboard objectives add note_vis4_z dummy
# 位置历史环是否已初始化（首次写入时把 5 个槽全填成当前位置，防未初始化槽被读成 0 = 世界原点）
scoreboard objectives add note_vis_ok dummy
# 阶段C 线性客户端插值（统一模型，2026-08-08 重写 / 2026-08-14 修订）：note_lin_dur = 插值时长 D
#   （普通=lt-2、玻璃=lt+dur-2：出生→终点隔 2 tick 且插值时钟从终点到达时开始，补偿渲染延迟1刻+间隔1刻）；
#   note_lin_t = 插值进度（0 起每 tick +1，move 算交互位置用）；note_lin_end = 终点 end×100（普通 0，玻璃 dist×dur/lt）
#   由 play/note/motion/init 设置、motion/start 与 active_note/move 消费（普通 0/1/2 与玻璃 4 共用）
scoreboard objectives add note_lin_dur dummy
scoreboard objectives add note_lin_t dummy
scoreboard objectives add note_lin_end dummy
scoreboard objectives add note_lin_sz_end dummy
# 混凝土 display_animation 分段（展示实体存储，concrete/init·seg2·seg3 用）：note_c_seg = 当前段（1 拉伸/2 平移/3 收缩）
scoreboard objectives add note_c_seg dummy
# 玻璃 display_animation 分段（展示实体存储，glass/init·seg2 用）：note_g_seg = 当前段（1 到位/2 穿过后段）
scoreboard objectives add note_g_seg dummy
# 混凝土交互实体 1 刻解耦：note_prev_cx/cy/cz = 混凝土展示实体上一刻头端世界坐标（×100，y 已减 size/2）
scoreboard objectives add note_prev_cx dummy
scoreboard objectives add note_prev_cy dummy
scoreboard objectives add note_prev_cz dummy
# 玻璃扫掠段 1 刻退位（★ 2026-10-21 去 marker 重写）：note_prev_tz/note_prev2_tz = 非线性玻璃展示实体
#   "上一刻/上上刻"局部 z（×100；move 每刻滚动）→ glass_sweep 读它构成 [T-2, T-1] 扫掠段
#   （旧 note_prev2_x/y/z 世界坐标版已随 marker 链废除）
scoreboard objectives add note_prev_tz dummy
scoreboard objectives add note_prev2_tz dummy
# 线性玻璃扫掠参数（summon 预存）：note_sweep_d = 每刻位移×100（钳 1600）、note_sweep_last = 运动窗口末刻
scoreboard objectives add note_sweep_d dummy
scoreboard objectives add note_sweep_last dummy
