# load/entity_cleanup：残留实体清理 —— 音符实体 / 标题展示体 / 计分板残留（★ 有局在跑时跳过）
# reload/重进存档都不清实体（storage/计分板/schedule 也都是持久的）。若上次这个局没正常结束、
# 旧音符实体残留且带相同 tag（mapid_nid、note_display 等）→ 新游戏 summon 用 @e[tag=...,limit=1]
# 配对时可能选中旧实体 → 新音符未初始化（无 note_linear_pending/note_id）→ 停出生位置
#（用户实测：reload 后第一次游戏前两个音符停出生位置，不 reload 第二次正常）。
# 无局在跑时清掉所有数据包音符实体，保证从干净状态开始（★ 2026-09-29：正有一局在跑时不清，见顶部 #keep_run）。
# 所有音符相关实体（展示/交互/玻璃 marker/混凝土 zone marker）都带基础 tag "note"（summon 时打）→ 一条清全。
execute unless score #keep_run play_state matches 1 run kill @e[tag=note]
# ★ 2026-10-01 谱面设置面板的「Axiom 改标题」展示实体不跨 reload / 重进存档存活（含撤销 60 秒到期任务）
execute if entity @e[tag=rhythm_axe_title_display] run function rhythm_axe:editor/menu/map/ops/map_title_display_clear
# 清空 note_* 计分板残留计分项（scoreboard players reset *；reload 不清计分板项，残留只能靠此清空）
# ★ 已在上方注册 objective（dummy），reset * 通配所有名字（含已死亡/已卸载音符残留项）
execute unless score #keep_run play_state matches 1 run function rhythm_axe:utilization/clear_note_scores
# ★ reload 的 clear_note_scores 用 reset * 会清掉【编辑器音符实体】的 note_id（展示↔交互配对计分板）。
#   编辑器实体带 tag=editor_note（非 note），不被上面的 kill 清除，但仍存活且靠 note_id 配对；
#   note_id 被清空后 place 无法移动交互实体（滞留召唤位置=混凝土判定位置）、tick_kill 无法按 id 清除交互实体。
#   若编辑器活跃，重建编辑器音符实体以恢复 note_id 配对（用当前播放头重新定位，位置不变）。
execute if data storage rhythm_axe:maps.editor {active:1b} run function rhythm_axe:editor/visual/refresh
