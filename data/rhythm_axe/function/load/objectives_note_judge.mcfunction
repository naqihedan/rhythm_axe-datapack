# load/objectives_note_judge：计分板注册 —— 混凝土段落判定 / 判定反馈 / 颜色 / 出生延迟
# 混凝土判定状态（交互实体存储，M2-F 段落判定）
#   note_c_density = density；note_c_dur = duration；note_c_seg_done = 当前段是否已判；
#   note_c_seg_end = 当前段结束寿命；note_c_seg_idx = 当前段索引；note_c_done = 全部段完成；
#   note_c_far = 判定区域远近标记（展示实体存储；1 = 水平距离 > 1 格，0 = ≤ 1 格。2026-09-21 去 marker 后新增）
scoreboard objectives add note_c_density dummy
scoreboard objectives add note_c_dur dummy
scoreboard objectives add note_c_seg_done dummy
scoreboard objectives add note_c_seg_end dummy
scoreboard objectives add note_c_seg_idx dummy
scoreboard objectives add note_c_seg_count dummy
scoreboard objectives add note_c_done dummy
scoreboard objectives add note_c_far dummy
# 染色玻璃持续时长（交互实体存储，M2-G 出窗：寿命 + duration <= 0 → 清除）
scoreboard objectives add note_glass_dur dummy
# 判定反馈组号（交互实体存储，M2-H 查表：note_hitsound / note_hit_particles = 音效/粒子组编号）
scoreboard objectives add note_hitsound dummy
scoreboard objectives add note_hit_particles dummy
# 音符颜色（混凝土默认组3动态破坏粒子用；交互实体/编辑器展示实体存储，缺省 0）
scoreboard objectives add note_color dummy
# 延迟 spawn 反馈计数（交互实体存储，2026-08-29：出生提前 4 刻，spawn 事件延后 4 刻执行）
scoreboard objectives add note_spawn_delay dummy
# 音符是否已开始运动（tick 事件每刻执行标记，2026-08-29）
scoreboard objectives add note_moving dummy
# 混凝土移动参数计分板（注册完毕）
