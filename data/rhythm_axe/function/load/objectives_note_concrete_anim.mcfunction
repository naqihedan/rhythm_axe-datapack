# load/objectives_note_concrete_anim：计分板注册 —— 混凝土朝向四元数 / 缓动 / 分段插值起点与时长
# 混凝土朝向四元数（展示实体存储，concrete_move 每 tick 写回 left_rotation 防插值拉偏）
scoreboard objectives add note_c_qx dummy
scoreboard objectives add note_c_qy dummy
scoreboard objectives add note_c_qz dummy
scoreboard objectives add note_c_qw dummy
# 混凝土缓动参数（展示实体存储，concrete_move 每 tick 应用 anim_easing/anim_power）
scoreboard objectives add note_c_easing dummy
scoreboard objectives add note_c_power dummy
# 混凝土段②客户端插值起点 tick（展示实体存储，seg2_client/seg2_merge 记录当前 #ct；concrete/tick 算交互实体段②进度用）
scoreboard objectives add note_c_seg2_s dummy
# 混凝土段①客户端插值起点 tick（展示实体存储，seg1_merge 记录当前 #ct；concrete/tick 算交互实体段①进度用）
scoreboard objectives add note_c_seg1_s dummy
# 混凝土段①客户端插值时长（展示实体存储，seg1_client 按模型算；concrete/tick 段②触发阈值 + 交互段①进度用）
scoreboard objectives add note_c_seg1_dur dummy
# 混凝土段①客户端插值延迟计数（展示实体存储，seg1_client 置 0；concrete/tick 每 tick +1，>=2 时 seg1_merge）
#   ★ 2026-09-05：seg1_s=4 与 seg1_dur=m-2 共同使 seg1_s+seg1_dur=m+2 → 段②到位=判定时刻（头端到位 s/2）
#     （曾试 >=4 使 seg1_s=6，导致头端晚 2 刻不到位、段③截断，故回退为 >=2）
scoreboard objectives add note_c_seg1_ticks dummy
