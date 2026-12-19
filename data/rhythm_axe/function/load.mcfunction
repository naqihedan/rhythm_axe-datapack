# 初始化整个数据包
# 会将整个数据包的属性进行重置
#
# ★ 结构：「超过十行」的段已拆到 load/ 子目录（load/<段名>.mcfunction），本文件只做按顺序调度 + 保留十行以内的短段。
#   ★ 顺序敏感：const 常量最先注册；计分板注册必须先于清场（kill / reset）；编辑器兜底在 options 兜底之后。
#====================常量====================
function rhythm_axe:load/const

#====================展示实体动画系统====================
function rhythm_axe:utilization/display_animation/init

#====================天空盒工具组件====================
# ⏸ 2026-10-25 打回：六面光照不一致（方案已否，见 节奏地图开发文档/todo.md）
# 取消下面这行注释即可重新启用（需先把 utilization/skybox/ 从 .gitignore 移出并一起提交）
# function rhythm_axe:utilization/skybox/init

# ★ 2026-09-29 /reload 不打断游玩：载入时先判「是否正有一局在跑」——is_running=1 且运行存储里还有音符。
#   #keep_run play_state = 1 ⇒ 本文件里所有「清空游玩状态」的动作全部跳过，主循环的 schedule 链接着跑。
#   （TimerQueue 是 SavedData，/reload 不会清它，所以链本来就活着；下面还会再补挂一次作兜底，重复链由 main_loop 自杀）
scoreboard players set #keep_run play_state 0
execute if score is_running play_state matches 1 if data storage rhythm_axe:runtime notes run scoreboard players set #keep_run play_state 1
#====================判定反馈组表==================== ★ 2026-09-29 有局在跑时跳过重建（别把游戏内改过的击打音效/视效冲回默认）
execute unless score #keep_run play_state matches 1 run function rhythm_axe:play/feedback/init

#====================游玩状态====================
function rhythm_axe:load/objectives_play

#====================玩家队伍（游玩侧名单）====================
# team player = 本局的玩家名单：切冒险模式 / 判定 / 扣血 / 进度条 / 音乐 只对 @a[team=player] 生效，
#   名单外的人 = 观众（原游戏模式、背包、属性一律不动）。名单由大厅「房间页」（room/，页面 21）维护。
#   ★ team add 重复执行会报「队伍已存在」⇒ 用 runtime 标记只建一次（队伍是否存在无法直接检测）。
execute unless data storage rhythm_axe:runtime {team_ready:1b} run team add player
execute unless data storage rhythm_axe:runtime {team_ready:1b} run data modify storage rhythm_axe:runtime team_ready set value 1b
# ★ 26.2 里选项名是 camelCase：friendlyFire（全小写 friendlyfire 会「错误的命令参数」⇒ 整个 load 不加载）
team modify player friendlyFire false
# play_player：每位玩家的「进入游戏前游戏模式」（0 生存/1 创造/2 冒险/3 旁观），结束游戏时按各自还原
scoreboard objectives add play_player dummy

#====================菜单系统（菜单层）====================
# menu_page：每位玩家**自己的**菜单页码（谱面总表用；每人独立 ⇒ 别人翻页不影响我的页）
scoreboard objectives add menu_page dummy
# options_page：每位玩家**自己的**设置面板页码（页面 22 用；0=游玩 / 1=编辑器 / 2=高级）
scoreboard objectives add options_page dummy
# 运行期 auto 标记（start 从 mods.auto 复制；判定系统读取）
execute unless score #keep_run play_state matches 1 run scoreboard players set auto play_state 0
# is_running 初始化：防上次游玩未正常走完 end_of_game（自动结束未到/退出/重载）导致残留 1，
#   之后 start_of_game 误判“已有谱面在运行”而无法重开。★ 2026-09-29：reload/重进存档时若正有一局在跑则保持 1（见上 #keep_run）——
# ★ 2026-09-29 /reload 不打断游玩：有局在跑（#keep_run=1）时保持 is_running=1，主循环链接着跑；
#   否则照旧归零（防残局卡住无法重开）。schedule 这行只为兜底：main_loop 顶部有「本刻已跑过 → return fail」守卫，
#   重复的链会自己结束，不会双倍推进 time。
execute unless score #keep_run play_state matches 1 run scoreboard players set is_running play_state 0
execute if score #keep_run play_state matches 1 run schedule function rhythm_axe:play/main_loop 1t

#====================音符实体计分板====================
function rhythm_axe:load/objectives_guide
function rhythm_axe:load/objectives_note_core
function rhythm_axe:load/objectives_note_motion
function rhythm_axe:load/objectives_note_concrete_anim
function rhythm_axe:load/objectives_note_judge

#====================设置====================
# 首次加载时初始化默认设置；之后 reload 保留玩家已保存的设置
scoreboard objectives add options dummy
execute unless score options_initialized const matches 1 run function rhythm_axe:options/reset_options
scoreboard players set options_initialized const 1

#====================gamerule======================
function rhythm_axe:load/gamerule

#====================编辑器====================
function rhythm_axe:load/editor_scores
function rhythm_axe:load/options_defaults
function rhythm_axe:load/options_migrate
function rhythm_axe:load/options_fallbacks
function rhythm_axe:load/editor_note_objectives
function rhythm_axe:load/trigger_channels

# 编辑器音符交互实体点击检测（时间戳）用
scoreboard objectives add nc_last_right dummy
scoreboard objectives add nc_last_attack dummy
# 唱片机判定方式设置（0 无保护 / 1 均衡 / 2 激进）
scoreboard objectives add jukebox_judgement_mode dummy
scoreboard players set #jukebox_judgement_mode jukebox_judgement_mode 0
# 编辑器播放进度 bossbar（默认隐藏）
bossbar add rhythm_axe:editor_progress {"text":"播放进度"}
bossbar set rhythm_axe:editor_progress visible false
# 重进存档提示：编辑器状态持久化在命令存储，未正常退出时提醒
execute store result score #temp editor run data get storage rhythm_axe:maps.editor active
execute if score #temp editor matches 1 run function rhythm_axe:editor/load_notice

#====================临时 UI 清理====================
function rhythm_axe:load/ui_cleanup

#====================残留实体清理（★ 修复 2026-08-08）====================
function rhythm_axe:load/entity_cleanup

#====================手持挥砍动画====================
function rhythm_axe:utilization/swing_item/init

#=====rating==============================

scoreboard objectives add rating dummy "玩家rating"
scoreboard objectives setdisplay list rating
function rhythm_axe:rating/init

tellraw @a [{"text":"[节奏地图] 数据包reload完成！","color":"green",bold:true}]
