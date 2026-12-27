# 面板 4：时间点设置。规范v2：值 = 行号×100 + 行内按钮号（行号 100 起）。
# 行100 时间:10001 减/10002 加/10003 使用当前; 行101 BPM:10101 编辑数值(dialog)
# 行102 拍号 bpb:10201 减/10202 加; 行103 每拍刻数 tpb:10301/10302; 行104 判定缩放:10401/10402
# 行105 导航:10501 上一个/10502 下一个; 行106 底部:10601确认 10602确认删除 10603确认新增 10604删除 10605返回(解除) 10606复制 10607粘贴 10608取消
# 行107 同步缩放开关组（★ 2026-10-29）：10701 音乐对齐 / 10702 长条时长 / 10703 飞行时长 / 10704 事件时间
# 行108 音频绝对毫秒（★ 2026-12-25）：10801 -10 / 10802 -1 / 10803 +1 / 10804 +10 / 10805 清除
# 行109 模式（★ 2026-12-25）：10901 游戏刻 / 10902 绝对时间
# 行110 末尾补偿刻（★ 2026-12-25）：11003 最小 / 11001 减 / 11002 加 / 11004 均摊 / 11007 自动
# 行111 跳过小节线（★ 2026-12-25）：11101 开关
# 行101 BPM（★ 2026-12-25 改为面板内加减）：10102 -1 / 10103 -0.1 / 10104 +0.1 / 10105 +1（10101 仍为精确输入对话框）
# timing_panel_open / timing_panel_new_open 设 current_panel=4。
# 入口白名单守卫（值域 10000..11199 覆盖本面板全部按钮）
execute unless score #click_value editor matches 10000..11199 run function rhythm_axe:editor/menu/wrong_panel
execute unless score #click_value editor matches 10000..11199 run return fail

execute if score #click_value editor matches 10001..10003 run data remove storage rhythm_axe:maps.editor editing.temp.music_time
# —— 时间（行1：101 减 / 102 加 / 103 使用当前）——
execute if score #click_value editor matches 10001 run data modify storage rhythm_axe:prop field_name set value "time"
execute if score #click_value editor matches 10002 run data modify storage rhythm_axe:prop field_name set value "time"
execute if score #click_value editor matches 10001 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 10002 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 10001..10002 run data modify storage rhythm_axe:prop min set value 0
execute if score #click_value editor matches 10001..10002 run function rhythm_axe:editor/menu/timing/panel/timing_panel_adjust with storage rhythm_axe:prop
execute if score #click_value editor matches 10003 run function rhythm_axe:editor/menu/timing/panel/timing_panel_use_now
# —— BPM（行2：201 精确输入对话框 / 202..205 面板内加减）——
execute if score #click_value editor matches 10101 run function rhythm_axe:editor/menu/dialog/dialog_open_bpm
execute if score #click_value editor matches 10102 run data modify storage rhythm_axe:prop delta set value -1000
execute if score #click_value editor matches 10103 run data modify storage rhythm_axe:prop delta set value -100
execute if score #click_value editor matches 10104 run data modify storage rhythm_axe:prop delta set value 100
execute if score #click_value editor matches 10105 run data modify storage rhythm_axe:prop delta set value 1000
execute if score #click_value editor matches 10102..10105 run function rhythm_axe:editor/menu/timing/panel/timing_panel_bpm_adjust with storage rhythm_axe:prop
# —— 拍号 bpb（行3：301 减 / 302 加）——
execute if score #click_value editor matches 10201 run data modify storage rhythm_axe:prop field_name set value "bpb"
execute if score #click_value editor matches 10202 run data modify storage rhythm_axe:prop field_name set value "bpb"
execute if score #click_value editor matches 10201 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 10202 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 10201..10202 run data modify storage rhythm_axe:prop min set value 1
execute if score #click_value editor matches 10201..10202 run function rhythm_axe:editor/menu/timing/panel/timing_panel_adjust with storage rhythm_axe:prop
# —— 每拍刻数 tpb（行4：401 减 / 402 加）——
execute if score #click_value editor matches 10301 run data modify storage rhythm_axe:prop field_name set value "tpb"
execute if score #click_value editor matches 10302 run data modify storage rhythm_axe:prop field_name set value "tpb"
execute if score #click_value editor matches 10301 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 10302 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 10301..10302 run data modify storage rhythm_axe:prop min set value 1
execute if score #click_value editor matches 10301..10302 run function rhythm_axe:editor/menu/timing/panel/timing_panel_adjust with storage rhythm_axe:prop
# —— 判定缩放（行5：501 减 / 502 加）——
execute if score #click_value editor matches 10401 run data modify storage rhythm_axe:prop field_name set value "judgement_scale"
execute if score #click_value editor matches 10402 run data modify storage rhythm_axe:prop field_name set value "judgement_scale"
execute if score #click_value editor matches 10401 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 10402 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 10401..10402 run data modify storage rhythm_axe:prop min set value 1
execute if score #click_value editor matches 10401..10402 run function rhythm_axe:editor/menu/timing/panel/timing_panel_adjust with storage rhythm_axe:prop
# —— 导航（行6：601 上一个 / 602 下一个）——
execute if score #click_value editor matches 10501 run function rhythm_axe:editor/menu/timing/panel/timing_panel_prev
execute if score #click_value editor matches 10502 run function rhythm_axe:editor/menu/timing/panel/timing_panel_next
# —— 底部动作（行7）——
execute if score #click_value editor matches 10601 run function rhythm_axe:editor/menu/timing/panel/timing_panel_confirm
execute if score #click_value editor matches 10602 run function rhythm_axe:editor/menu/timing/panel/timing_panel_delete
execute if score #click_value editor matches 10603 run function rhythm_axe:editor/menu/timing/panel/timing_panel_new_confirm
execute if score #click_value editor matches 10604 run function rhythm_axe:editor/menu/timing/panel/timing_panel_delete_arm
execute if score #click_value editor matches 10605 run function rhythm_axe:editor/menu/timing/panel/timing_panel_delete_disarm
execute if score #click_value editor matches 10606 run function rhythm_axe:editor/menu/timing/panel/timing_panel_copy
execute if score #click_value editor matches 10607 run function rhythm_axe:editor/menu/timing/panel/timing_panel_paste
execute if score #click_value editor matches 10608 run function rhythm_axe:editor/menu/timing/panel/timing_panel_cancel
# —— 行107 同步缩放开关组（★ 2026-10-29）：改 tpb 时按 tps 比值同步换算谱面内容 ——
execute if score #click_value editor matches 10701 run data modify storage rhythm_axe:prop st_name set value "editor_scale_time"
execute if score #click_value editor matches 10701 run data modify storage rhythm_axe:prop st_label set value "音乐对齐"
execute if score #click_value editor matches 10702 run data modify storage rhythm_axe:prop st_name set value "editor_scale_hold"
execute if score #click_value editor matches 10702 run data modify storage rhythm_axe:prop st_label set value "长条时长"
execute if score #click_value editor matches 10703 run data modify storage rhythm_axe:prop st_name set value "editor_scale_life"
execute if score #click_value editor matches 10703 run data modify storage rhythm_axe:prop st_label set value "飞行时长"
execute if score #click_value editor matches 10704 run data modify storage rhythm_axe:prop st_name set value "editor_scale_event"
execute if score #click_value editor matches 10704 run data modify storage rhythm_axe:prop st_label set value "事件时间"
execute if score #click_value editor matches 10701..10704 run function rhythm_axe:editor/menu/timing/panel/timing_scale_toggle with storage rhythm_axe:prop
execute if score #click_value editor matches 10701..10704 run data remove storage rhythm_axe:prop st_name
execute if score #click_value editor matches 10701..10704 run data remove storage rhythm_axe:prop st_label
# 行108～110 重新使用原有号段，旧聊天按钮也只能改暂存。
execute if score #click_value editor matches 10801 run execute if data storage rhythm_axe:maps.editor editing.temp.music_time run data modify storage rhythm_axe:maps.editor editing.anchor_delta set value -10
execute if score #click_value editor matches 10802 run execute if data storage rhythm_axe:maps.editor editing.temp.music_time run data modify storage rhythm_axe:maps.editor editing.anchor_delta set value -1
execute if score #click_value editor matches 10803 run execute if data storage rhythm_axe:maps.editor editing.temp.music_time run data modify storage rhythm_axe:maps.editor editing.anchor_delta set value 1
execute if score #click_value editor matches 10804 run execute if data storage rhythm_axe:maps.editor editing.temp.music_time run data modify storage rhythm_axe:maps.editor editing.anchor_delta set value 10
execute if score #click_value editor matches 10805 run data remove storage rhythm_axe:maps.editor editing.temp.music_time
execute if score #click_value editor matches 10801..10805 run function rhythm_axe:editor/menu/timing/panel/timing_panel
execute if score #click_value editor matches 10901 run data remove storage rhythm_axe:maps.editor editing.temp.music_time
execute if score #click_value editor matches 10902 unless data storage rhythm_axe:maps.editor editing.temp.music_time unless data storage rhythm_axe:maps.editor editing.temp{time:0} run data modify storage rhythm_axe:maps.editor editing.temp.music_time set from storage rhythm_axe:maps.editor editing.abs_ms
execute if score #click_value editor matches 10901..10902 run function rhythm_axe:editor/menu/timing/panel/timing_panel
execute if score #click_value editor matches 11001 run data modify storage rhythm_axe:prop delta set value -1
execute if score #click_value editor matches 11002 run data modify storage rhythm_axe:prop delta set value 1
execute if score #click_value editor matches 11001..11002 run execute if data storage rhythm_axe:maps.editor editing.temp.music_time run function rhythm_axe:editor/menu/timing/panel/timing_panel_comp_adjust with storage rhythm_axe:prop
execute if score #click_value editor matches 11003 run execute if data storage rhythm_axe:maps.editor editing.temp.music_time run data modify storage rhythm_axe:maps.editor editing.temp.compensation set value 0
execute if score #click_value editor matches 11003 run function rhythm_axe:editor/menu/timing/panel/timing_panel
execute if score #click_value editor matches 11004 run execute if data storage rhythm_axe:maps.editor editing.temp.music_time run data modify storage rhythm_axe:maps.editor editing.temp.compensation set value -1
execute if score #click_value editor matches 11004 run function rhythm_axe:editor/menu/timing/panel/timing_panel
execute if score #click_value editor matches 11007 run execute if data storage rhythm_axe:maps.editor editing.temp.music_time run data modify storage rhythm_axe:maps.editor editing.temp.compensation set value -2
execute if score #click_value editor matches 11007 run function rhythm_axe:editor/menu/timing/panel/timing_panel
# —— 行111 跳过小节线 ——
execute if score #click_value editor matches 11101 unless data storage rhythm_axe:maps.editor editing.temp{skip_bar:1b} run scoreboard players set #skip_bar_tog editor 1
execute if score #click_value editor matches 11101 if data storage rhythm_axe:maps.editor editing.temp{skip_bar:1b} run scoreboard players set #skip_bar_tog editor 0
execute if score #click_value editor matches 11101 if score #skip_bar_tog editor matches 1 run data modify storage rhythm_axe:maps.editor editing.temp.skip_bar set value 1b
execute if score #click_value editor matches 11101 if score #skip_bar_tog editor matches 0 run data remove storage rhythm_axe:maps.editor editing.temp.skip_bar
execute if score #click_value editor matches 11101 run function rhythm_axe:editor/menu/timing/panel/timing_panel
