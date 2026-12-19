# 面板 2：谱面设置。规范v2：值 = 行号×100 + 行内按钮号（行号 100 起）。
# 文本字段行：标题行100 = 10001 对话框编辑文本 / 10002 生成文本展示实体 / 10003 应用展示实体文字信息；
#   曲师10101/谱面作者10102/音乐10201/mapid10401/结束时间10501；传送行106: 10601 off 10602 on 10603 tp
# ★ 行103（2026-10-01 改）：10301/10302 预览起点 ∓10 刻、10303/10304 预览时长 ∓1 刻、
#    10305【使用当前时间】= 把当前音乐位置填进预览起点；10306【截到播放头】= 把起点到播放头的时差填进预览时长
#    （原 10301 是「预览音频」文本框，已废弃）
# spawn 行107: 10701..10706 = X-/X+/Y-/Y+/Z-/Z+；角度行109: 10901..10904 = yaw-/yaw+/pitch-/pitch+
# 行108 已空（原【整理音符顺序】10801 于 2026-09-15 迁到主菜单，处理分支见 panel1；值不变）
# ★ 行108 自 2026-10-28 起启用为「谱面音乐偏移」：10802/−20 10803/−1 10804/+1 10805/+20 10806/【输入数值】
#   （列码从 02 起，避开历史值 10801；`min = 0` —— 只有延后没有提前，见《游玩谱面.md》）
# 行110 人数 11001/11002；行111 血量 11101/11102；行112 进度条色 11201/11202
# 行113 用玩家 11301 位置 / 11302 角度 / 11303 对齐方块中心（XZ）；行114 保存11401 / 取消11402
# map_panel_open 设 current_panel=2。
# 入口白名单守卫（值域 10000..11499 和定数 11521..11526）
execute unless score #click_value editor matches 10000..11499 unless score #click_value editor matches 11521..11526 run function rhythm_axe:editor/menu/wrong_panel
execute unless score #click_value editor matches 10000..11499 unless score #click_value editor matches 11521..11526 run return fail

# —— 文本输入（每字段一个按钮，列码 01；同一行再挂一个字段时用列码 02，如 10102）——
execute if score #click_value editor matches 10001 run function rhythm_axe:editor/menu/dialog/dialog_open_title
# 10002【生成文本展示实体】/ 10003【应用展示实体文字信息】：Axiom 改标题通道（2026-10-01）
execute if score #click_value editor matches 10002 run function rhythm_axe:editor/menu/map/ops/map_title_display_spawn
execute if score #click_value editor matches 10003 run function rhythm_axe:editor/menu/map/ops/map_title_display_copy
execute if score #click_value editor matches 10101 run function rhythm_axe:editor/menu/dialog/dialog_open_author
execute if score #click_value editor matches 10102 run function rhythm_axe:editor/menu/dialog/dialog_open_charter
execute if score #click_value editor matches 10201 run function rhythm_axe:editor/menu/dialog/dialog_open_music
# —— 预览起点/时长（行103：10301/10302 起点 ∓10 刻，10303/10304 时长 ∓1 刻）——
#   单位都是「刻」，1 刻 = 50ms；显示换算见 map_panel 里的 map_preview_row
#   ⚠️ delta 只能是 ±1/±10/±100 之外的任意值也没问题（map_int_adjust 用分数中转，不再依赖 const 表）
execute if score #click_value editor matches 10301 run data modify storage rhythm_axe:prop field_name set value "preview_start"
execute if score #click_value editor matches 10302 run data modify storage rhythm_axe:prop field_name set value "preview_start"
execute if score #click_value editor matches 10303 run data modify storage rhythm_axe:prop field_name set value "preview_len"
execute if score #click_value editor matches 10304 run data modify storage rhythm_axe:prop field_name set value "preview_len"
execute if score #click_value editor matches 10301 run data modify storage rhythm_axe:prop delta set value -10
execute if score #click_value editor matches 10302 run data modify storage rhythm_axe:prop delta set value 10
execute if score #click_value editor matches 10303 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 10304 run data modify storage rhythm_axe:prop delta set value 1
# 10305 = 【使用当前时间】：把当前音乐位置填进预览起点（见 map_preview_use_head）
execute if score #click_value editor matches 10305 run function rhythm_axe:editor/menu/map/ops/map_preview_use_head
# 10306 = 【截到播放头】：把「预览起点 → 当前播放头」的时差填进预览时长（见 map_preview_len_span）
execute if score #click_value editor matches 10306 run function rhythm_axe:editor/menu/map/ops/map_preview_len_span
execute if score #click_value editor matches 10301..10302 run data modify storage rhythm_axe:prop min set value 0
execute if score #click_value editor matches 10301..10302 run data modify storage rhythm_axe:prop max set value 100000
execute if score #click_value editor matches 10303..10304 run data modify storage rhythm_axe:prop min set value 1
execute if score #click_value editor matches 10303..10304 run data modify storage rhythm_axe:prop max set value 12000
execute if score #click_value editor matches 10301..10304 run function rhythm_axe:editor/menu/map/ops/map_int_adjust with storage rhythm_axe:prop
execute if score #click_value editor matches 10401 run function rhythm_axe:editor/menu/dialog/dialog_open_mapid
execute if score #click_value editor matches 10501 run function rhythm_axe:editor/menu/dialog/dialog_open_end_time
# —— 行108：谱面音乐偏移（★ 2026-10-28）10802=−20 / 10803=−1 / 10804=+1 / 10805=+20 / 10806=【输入数值】——
#   值域 min = 0（只有延后，不能提前；负数无意义）→ map_int_adjust 带钳制
#   ⚠ 10801 是历史上【整理音符顺序】的值（已迁到主菜单，分支见 panel1），本行从列码 02 起用
execute if score #click_value editor matches 10802 run data modify storage rhythm_axe:prop field_name set value "music_offset"
execute if score #click_value editor matches 10803 run data modify storage rhythm_axe:prop field_name set value "music_offset"
execute if score #click_value editor matches 10804 run data modify storage rhythm_axe:prop field_name set value "music_offset"
execute if score #click_value editor matches 10805 run data modify storage rhythm_axe:prop field_name set value "music_offset"
execute if score #click_value editor matches 10802 run data modify storage rhythm_axe:prop delta set value -20
execute if score #click_value editor matches 10803 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 10804 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 10805 run data modify storage rhythm_axe:prop delta set value 20
execute if score #click_value editor matches 10802..10805 run data modify storage rhythm_axe:prop min set value 0
execute if score #click_value editor matches 10802..10805 run data modify storage rhythm_axe:prop max set value 100000
execute if score #click_value editor matches 10802..10805 run function rhythm_axe:editor/menu/map/ops/map_int_adjust with storage rhythm_axe:prop
# 10806 = 【输入数值】对话框
execute if score #click_value editor matches 10806 run function rhythm_axe:editor/menu/dialog/dialog_open_music_offset
# —— 传送行（701 不传送 / 702 设为传送 / 703 传送动作）——
execute if score #click_value editor matches 10601 run function rhythm_axe:editor/menu/map/ops/map_set_teleport {"value":"0b"}
execute if score #click_value editor matches 10602 run function rhythm_axe:editor/menu/map/ops/map_set_teleport {"value":"1b"}
execute if score #click_value editor matches 10603 run function rhythm_axe:editor/menu/map/ops/map_tp_to_spawn

# —— 初始位置 spawn X/Y/Z（行8：801..806）——
execute if score #click_value editor matches 10701 run data modify storage rhythm_axe:prop field_name set value "spawn_x"
execute if score #click_value editor matches 10702 run data modify storage rhythm_axe:prop field_name set value "spawn_x"
execute if score #click_value editor matches 10703 run data modify storage rhythm_axe:prop field_name set value "spawn_y"
execute if score #click_value editor matches 10704 run data modify storage rhythm_axe:prop field_name set value "spawn_y"
execute if score #click_value editor matches 10705 run data modify storage rhythm_axe:prop field_name set value "spawn_z"
execute if score #click_value editor matches 10706 run data modify storage rhythm_axe:prop field_name set value "spawn_z"
execute if score #click_value editor matches 10701 run data modify storage rhythm_axe:prop delta set value -10
execute if score #click_value editor matches 10702 run data modify storage rhythm_axe:prop delta set value 10
execute if score #click_value editor matches 10703 run data modify storage rhythm_axe:prop delta set value -10
execute if score #click_value editor matches 10704 run data modify storage rhythm_axe:prop delta set value 10
execute if score #click_value editor matches 10705 run data modify storage rhythm_axe:prop delta set value -10
execute if score #click_value editor matches 10706 run data modify storage rhythm_axe:prop delta set value 10
execute if score #click_value editor matches 10701..10706 run data modify storage rhythm_axe:prop min set value -1000000
execute if score #click_value editor matches 10701..10706 run data modify storage rhythm_axe:prop max set value 1000000
execute if score #click_value editor matches 10701..10706 run function rhythm_axe:editor/menu/map/ops/map_spawn_adjust with storage rhythm_axe:prop

# —— 初始角度（行10：1001..1004 yaw/pitch）——
execute if score #click_value editor matches 10901 run data modify storage rhythm_axe:prop field_name set value "spawn_yaw"
execute if score #click_value editor matches 10902 run data modify storage rhythm_axe:prop field_name set value "spawn_yaw"
execute if score #click_value editor matches 10903 run data modify storage rhythm_axe:prop field_name set value "spawn_pitch"
execute if score #click_value editor matches 10904 run data modify storage rhythm_axe:prop field_name set value "spawn_pitch"
execute if score #click_value editor matches 10901 run data modify storage rhythm_axe:prop delta set value -100
execute if score #click_value editor matches 10902 run data modify storage rhythm_axe:prop delta set value 100
execute if score #click_value editor matches 10903 run data modify storage rhythm_axe:prop delta set value -100
execute if score #click_value editor matches 10904 run data modify storage rhythm_axe:prop delta set value 100
execute if score #click_value editor matches 10901..10902 run data modify storage rhythm_axe:prop min set value -18000
execute if score #click_value editor matches 10901..10902 run data modify storage rhythm_axe:prop max set value 18000
execute if score #click_value editor matches 10903..10904 run data modify storage rhythm_axe:prop min set value -9000
execute if score #click_value editor matches 10903..10904 run data modify storage rhythm_axe:prop max set value 9000
execute if score #click_value editor matches 10901..10904 run function rhythm_axe:editor/menu/map/ops/map_spawn_adjust with storage rhythm_axe:prop

# —— 人数（行11：1101/1102）——
execute if score #click_value editor matches 11001 run data modify storage rhythm_axe:prop field_name set value "player_count"
execute if score #click_value editor matches 11002 run data modify storage rhythm_axe:prop field_name set value "player_count"
execute if score #click_value editor matches 11001 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 11002 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 11001..11002 run function rhythm_axe:editor/menu/map/ops/map_adjust with storage rhythm_axe:prop
# —— 血量（行12：1201/1202）——
execute if score #click_value editor matches 11101 run data modify storage rhythm_axe:prop field_name set value "health"
execute if score #click_value editor matches 11102 run data modify storage rhythm_axe:prop field_name set value "health"
execute if score #click_value editor matches 11101 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 11102 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 11101..11102 run function rhythm_axe:editor/menu/map/ops/map_adjust with storage rhythm_axe:prop

# —— 进度条颜色（行13：1301/1302，0-6 循环）——
execute if score #click_value editor matches 11201 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 11202 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 11201..11202 run function rhythm_axe:editor/menu/map/ops/map_progress_color with storage rhythm_axe:prop

# —— 用玩家（行14）：1401 位置（坐标保留 1 位小数） / 1402 角度（保留整数） / 1403 对齐方块中心（XZ） ——
execute if score #click_value editor matches 11301 run function rhythm_axe:editor/menu/map/ops/map_use_player_pos
execute if score #click_value editor matches 11302 run function rhythm_axe:editor/menu/map/ops/map_use_player_rotation
execute if score #click_value editor matches 11303 run function rhythm_axe:editor/menu/map/ops/map_spawn_snap_center

# —— 保存/取消/重置标题（行114）：11401 保存 / 11402 取消 / 11403 重置谱面标题（弹确认框）——
execute if score #click_value editor matches 11401 run function rhythm_axe:editor/menu/map/panel/map_panel_save
execute if score #click_value editor matches 11402 run function rhythm_axe:editor/menu/map/panel/map_panel_cancel
execute if score #click_value editor matches 11403 run function rhythm_axe:editor/menu/map/ops/map_title_reset_ask

# —— 行108【整理音符顺序】：2026-09-15 迁到主菜单（值不变 10801）→ 分支见 panel1

# 定数行（跳过共用组 11501..11515）
execute if score #click_value editor matches 11521..11524 run function rhythm_axe:rating/adjust
execute if score #click_value editor matches 11525 run dialog show @s rhythm_axe:editor_rating
execute if score #click_value editor matches 11526 run function rhythm_axe:rating/adjust

# 行 114 的 04～09 已用于面板 18。翻页只刷新，不重建暂存副本。
execute if score #click_value editor matches 11410 run data modify storage rhythm_axe:maps.editor map_settings_page set value 1
execute if score #click_value editor matches 11411 run data modify storage rhythm_axe:maps.editor map_settings_page set value 2
execute if score #click_value editor matches 11410..11411 run function rhythm_axe:editor/menu/map/panel/map_panel_refresh
