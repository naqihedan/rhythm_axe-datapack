# 恢复先前会话时不会经过 finish_open，旧时间点在此转换。
execute if data storage rhythm_axe:maps.editor history_cursor unless data storage rhythm_axe:maps.editor history[-1].timing_points[].compensation run rhythm_axe_mod timing migrate
# 重进存档提示（load 时调用）：编辑器状态持久化在命令存储中，重进存档仍保留
# 仅在编辑器确实开过（history_cursor 存在）时提示，避免残留计分板误报
execute if data storage rhythm_axe:maps.editor history_cursor run function rhythm_axe:editor/load_notice_go
