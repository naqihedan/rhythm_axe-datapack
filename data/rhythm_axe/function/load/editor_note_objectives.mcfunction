# load/editor_note_objectives：计分板注册 —— 编辑器音符实体（展示 / 判定 / 保护 / 扫掠 / 位置）
# 编辑器音符展示实体参数（visual/：place/tick 按实体读；每个字段一个 objective，与游玩 note_c_* 同模式）
scoreboard objectives add editor_n_birth dummy
scoreboard objectives add editor_n_time dummy
scoreboard objectives add editor_n_end dummy
scoreboard objectives add editor_n_dist dummy
scoreboard objectives add editor_n_type dummy
scoreboard objectives add editor_n_dur dummy
scoreboard objectives add editor_n_density dummy
scoreboard objectives add editor_n_lt dummy
scoreboard objectives add editor_n_easing dummy
scoreboard objectives add editor_n_power dummy
scoreboard objectives add editor_n_len dummy
scoreboard objectives add editor_n_seg dummy
scoreboard objectives add editor_n_seg_count dummy
scoreboard objectives add editor_n_size dummy
scoreboard objectives add editor_n_idx dummy
# 编辑器判定保护（真实判定模式；0=未保护 1=保护中）与保护期记录的寿命（哨兵 -1 = 无记录）
#   照搬游玩 note_protect / note_recorded_life（见 editor/judge/protect）
scoreboard objectives add editor_n_protect dummy
scoreboard objectives add editor_n_rec_life dummy
scoreboard objectives add editor_n_hit dummy
scoreboard objectives add editor_n_c_last dummy
# 玻璃判定（2026-09-21）：vvx/vvy/vvz = 上一刻视觉中心×1000（CCD 扫掠起点）；命中冷却改用 editor 假玩家 #ed_g_cd
# ★ 2026-10-21 去交互实体借用：editor_n_ptz = 上一刻局部 z（×100，扫掠段起点；glass_check 每刻回写）
scoreboard objectives add editor_n_ptz dummy
# 编辑器音符判定位置与起始偏移（place 算交互实体世界坐标用；×1000）
scoreboard objectives add editor_n_px dummy
scoreboard objectives add editor_n_py dummy
scoreboard objectives add editor_n_pz dummy
scoreboard objectives add editor_n_vx dummy
scoreboard objectives add editor_n_vy dummy
scoreboard objectives add editor_n_vz dummy
scoreboard objectives add editor_n_vvx dummy
scoreboard objectives add editor_n_vvy dummy
scoreboard objectives add editor_n_vvz dummy
scoreboard objectives add editor_n_sx dummy
scoreboard objectives add editor_n_sy dummy
scoreboard objectives add editor_n_sz dummy
