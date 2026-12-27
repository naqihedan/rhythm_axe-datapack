# 新操作开始：若当前不在历史末尾（撤销过），丢弃 cursor 之后的分支快照
# 截断条件：history 长度 > cursor + 1
execute store result score #history_size editor run data get storage rhythm_axe:maps.editor history
execute store result score #temp_cursor editor run data get storage rhythm_axe:maps.editor history_cursor
scoreboard players operation #temp editor = #temp_cursor editor
scoreboard players add #temp editor 1
# ★ 保存基线失效防护：若已保存的快照位于将被丢弃的 redo 分支（saved_cursor > cursor），
#   设 saved_cursor=-1（无保存基线）→ 未保存计数 >0，避免计数错误/越界
execute store result score #temp_saved editor run data get storage rhythm_axe:maps.editor saved_cursor
execute if score #temp_saved editor > #temp_cursor editor run data modify storage rhythm_axe:maps.editor saved_cursor set value -1
scoreboard players reset #temp_saved editor
execute if score #history_size editor > #temp editor run function rhythm_axe:editor/file/truncate
# 记录操作所在面板（撤销/重做后回此面板；每次操作覆盖，存的是最新操作发生时的面板）
# ★ 2026-08-28 优先用操作发起面板 editing.panel_from（设置面板打开时记录=从哪个列表来），
#   否则当前面板——撤销后回到按下按钮的那个面板（如时间点列表），而非操作完成时的设置面板
# ★ 2026-10-29：先钳到合法值。`store result ... run data get` 对**不存在的路径**会写 0，
#   而 0 被 8/9 分支 `current_panel set from undo_panel` 写回后，resume 的 23 个面板分支全不命中
#   ⇒ 点【返回编辑器】静默无反应。（resume 已补兜底，这里从源头避免脏值。）
scoreboard players set #undo_pn editor 1
execute store result score #undo_pn editor run data get storage rhythm_axe:maps.editor current_panel
execute unless score #undo_pn editor matches 1..23 run scoreboard players set #undo_pn editor 1
execute store result storage rhythm_axe:maps.editor undo_panel int 1 run scoreboard players get #undo_pn editor
execute if data storage rhythm_axe:maps.editor editing.panel_from run data modify storage rhythm_axe:maps.editor undo_panel set from storage rhythm_axe:maps.editor editing.panel_from
scoreboard players reset #undo_pn editor
data remove storage rhythm_axe:maps.editor editing.panel_from
# ★ 2026-08-28 撤销污染修复：备份当前工作副本（history[-1]）到独立快照
#   操作会直接改写 history[-1]（= history[history_cursor]，末尾快照），commit 时先把它 append
#   为新快照，再从本备份恢复被污染的原快照 → 撤销回退到的快照保持干净、真正生效
data modify storage rhythm_axe:undo pre_snapshot set from storage rhythm_axe:maps.editor history[-1]

data remove storage rhythm_axe:maps.editor timing_dirty
scoreboard players set #anchor_ok editor 1
