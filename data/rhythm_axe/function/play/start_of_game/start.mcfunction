# 开始游戏（宏参数 mapid）
# 把谱面读取成可玩形式并进入主循环
#arg: mapid

# 复制谱面到运行存储（运行期只读）
# 先清空 runtime 的**全部谱面根字段**（merge 不会删除源没有的旧键 ⇒ 必须逐个清）
# 用 if data 保护，键不存在时不报错
# ★ 2026-12-19 修复「游玩时音乐比谱面晚一大截」（用户报：编辑器对得上、正式游玩整首延后约 0.5 秒）：
#   旧写法只清 notes/timing_points/events，其余字段指望 merge 覆盖 —— 但 merge 只覆盖**源里有的键**，
#   源里没有的键会原样留着。实测现场：先玩 mobilys（谱面 music_offset=516）再玩 goodworld/lament_rain
#   （两张谱面都没有该字段）⇒ rhythm_axe:runtime.music_offset 一直是 516 ⇒ 客户端按谱面偏移
#   **预卷静音 516ms** 才出声（日志 `[MusicPreroll] 音乐延后 516ms`），音乐整体晚半秒；
#   编辑器走的是工作副本（没有该字段 = 0）所以只有游玩歪，症状正是「编辑对得上、游玩晚一大截」。
#   同族的坑：end_time / progress_color / rating_constant / health / music / title 等一旦残留，
#   会出现「上一张谱面的结束点 / 进度条颜色 / 血量 / 曲子被带到本局」，同样难查。
#   ⇒ 清理清单与 editor/file/save 的逐字段 remove **保持一致**，两边就是一份谱面根字段总表。
#   ⚠️ 新增谱面根字段时必须三处同改（漏一处就会出问题）：
#     ① 本文件这里加一行清理  ② editor/file/save.mcfunction 加一行 remove
#     ③ 节奏地图开发文档/谱面存储格式.md 的「谱面根标签」结构表
#   漏改的后果：上一张谱面的该字段值会残留到下一张谱面。例如先玩 A 谱面（X=100），
#   再玩没有 X 字段的 B 谱面时，runtime.X 仍是 100 —— B 也就错误地继承了 A 的设置。
#   校验：python scripts/check_map_fields_sync.py --doc（0=同步；漏项会逐条列出）
execute if data storage rhythm_axe:runtime id run data remove storage rhythm_axe:runtime id
execute if data storage rhythm_axe:runtime title run data remove storage rhythm_axe:runtime title
execute if data storage rhythm_axe:runtime title_gradient run data remove storage rhythm_axe:runtime title_gradient
execute if data storage rhythm_axe:runtime artist run data remove storage rhythm_axe:runtime artist
execute if data storage rhythm_axe:runtime charter run data remove storage rhythm_axe:runtime charter
execute if data storage rhythm_axe:runtime author run data remove storage rhythm_axe:runtime author
execute if data storage rhythm_axe:runtime music run data remove storage rhythm_axe:runtime music
execute if data storage rhythm_axe:runtime preview run data remove storage rhythm_axe:runtime preview
execute if data storage rhythm_axe:runtime preview_start run data remove storage rhythm_axe:runtime preview_start
execute if data storage rhythm_axe:runtime preview_len run data remove storage rhythm_axe:runtime preview_len
execute if data storage rhythm_axe:runtime teleport run data remove storage rhythm_axe:runtime teleport
execute if data storage rhythm_axe:runtime spawn_pos run data remove storage rhythm_axe:runtime spawn_pos
execute if data storage rhythm_axe:runtime spawn_x run data remove storage rhythm_axe:runtime spawn_x
execute if data storage rhythm_axe:runtime spawn_y run data remove storage rhythm_axe:runtime spawn_y
execute if data storage rhythm_axe:runtime spawn_z run data remove storage rhythm_axe:runtime spawn_z
execute if data storage rhythm_axe:runtime spawn_yaw run data remove storage rhythm_axe:runtime spawn_yaw
execute if data storage rhythm_axe:runtime spawn_pitch run data remove storage rhythm_axe:runtime spawn_pitch
execute if data storage rhythm_axe:runtime player_count run data remove storage rhythm_axe:runtime player_count
execute if data storage rhythm_axe:runtime health run data remove storage rhythm_axe:runtime health
execute if data storage rhythm_axe:runtime rating_constant run data remove storage rhythm_axe:runtime rating_constant
execute if data storage rhythm_axe:runtime end_time run data remove storage rhythm_axe:runtime end_time
execute if data storage rhythm_axe:runtime progress_color run data remove storage rhythm_axe:runtime progress_color
execute if data storage rhythm_axe:runtime music_offset run data remove storage rhythm_axe:runtime music_offset
execute if data storage rhythm_axe:runtime osu_creator run data remove storage rhythm_axe:runtime osu_creator
execute if data storage rhythm_axe:runtime osu_version run data remove storage rhythm_axe:runtime osu_version
execute if data storage rhythm_axe:runtime highest_score run data remove storage rhythm_axe:runtime highest_score
execute if data storage rhythm_axe:runtime editor_playhead run data remove storage rhythm_axe:runtime editor_playhead
execute if data storage rhythm_axe:runtime notes run data remove storage rhythm_axe:runtime notes
execute if data storage rhythm_axe:runtime timing_points run data remove storage rhythm_axe:runtime timing_points
execute if data storage rhythm_axe:runtime events run data remove storage rhythm_axe:runtime events
# 非谱面键的运行残留（merge 不会碰它们，必须显式清）：
#   cur_cmd —— 上一局最后一条事件命令（共享宏通道，残留会被 event/execute 宏执行，2026-09-13 修复）
#   hit_events —— 上一局的音符击打事件（按 note_id 存，兜底清防残留）
#   finished —— 上一局「是否跑完」标记（check_finished 每局重写，但提前中断时不写 ⇒ 别让它串到下一局）
execute if data storage rhythm_axe:runtime cur_cmd run data remove storage rhythm_axe:runtime cur_cmd
execute if data storage rhythm_axe:runtime hit_events run data remove storage rhythm_axe:runtime hit_events
execute if data storage rhythm_axe:runtime finished run data remove storage rhythm_axe:runtime finished
$data modify storage rhythm_axe:runtime {} merge from storage rhythm_axe:maps.$(mapid)
$data modify storage rhythm_axe:runtime mapid set value "$(mapid)"
# 旧谱面无 artist（曲师）字段 → 补兜底（结算标题行的 nbt 组件必须取得到路径）
execute unless data storage rhythm_axe:runtime artist run data modify storage rhythm_axe:runtime artist set value "(未知)"
# ===== 音乐预热（越早越好）=====
# ★ 2026-09-19：从 init_game 末尾提前到这里（谱面刚 merge 完就发），让后台解码与后续初始化并行
#   见 start_of_game/preload_music.mcfunction；谱面无 music 字段则不预热
execute if data storage rhythm_axe:runtime music run function rhythm_axe:play/start_of_game/preload_music with storage rhythm_axe:runtime
# 谱面格式校验（雏形；方案 B = 只警告、不阻止开局）
# ★ 必须放在 spawn_x/y/z 兜底之前：否则"teleport 为真但缺 spawn_x"判不出来（已被兜底成 0.0）
function rhythm_axe:play/map_check
# 生成标题组件 runtime.title_comp（JSON 组件串直接注入；裸纯文本合成字面组件；复合/列表走 nbt+interpret）
data remove storage rhythm_axe:prop title
data remove storage rhythm_axe:prop title_comp
data modify storage rhythm_axe:prop title set from storage rhythm_axe:runtime title
execute unless data storage rhythm_axe:prop title run data modify storage rhythm_axe:prop title set value "(无标题)"
execute if data storage rhythm_axe:prop {title:""} run data modify storage rhythm_axe:prop title set value "(无标题)"
data modify storage rhythm_axe:prop src set value "rhythm_axe:runtime"
execute if data storage rhythm_axe:prop title run function rhythm_axe:utilization/title_comp with storage rhythm_axe:prop
data modify storage rhythm_axe:runtime title_comp set from storage rhythm_axe:prop title_comp
data remove storage rhythm_axe:prop title
data remove storage rhythm_axe:prop title_comp
data remove storage rhythm_axe:prop src

# 运行标记
scoreboard players set is_running play_state 1

# 玩家初始化
# 记录进入前游戏模式（结束游戏时还原；1.20.2+ 无法读玩家 NBT，改用 gamemode 选择器判断）
# ★ 2026-09-26 玩家队伍：以下一切只对 **队伍 player 成员**（= 本局名单）生效，名单由大厅「房间页」维护。
#   prev_gamemode 也从「全局单值」改成**按玩家**存 `play_player`（原来多人下会把所有人还原成同一个模式）。
#   模式数值：0=生存 1=创造 2=冒险 3=旁观（默认 2：缺分时按冒险兜底）
scoreboard players set @a[team=player] play_player 2
execute as @a[team=player,gamemode=survival] run scoreboard players set @s play_player 0
execute as @a[team=player,gamemode=creative] run scoreboard players set @s play_player 1
execute as @a[team=player,gamemode=spectator] run scoreboard players set @s play_player 3
gamemode adventure @a[team=player,gamemode=!adventure]
scoreboard players set #dbg play_state 3
effect give @a[team=player] minecraft:instant_health 1 255 true
effect give @a[team=player] minecraft:resistance 5 255 true
# 标记为游玩中：直接读 `@a[team=player]`，不再用 tag playing（2026-09-26 删，避免两套状态不同步）
# 激活唱片机点击 advancement（完整获得 → 触发器检测）
# 26.x 已验证：grant 整个激活后永久生效（即使 reward 里 revoke 整个，后续点击仍每次触发一次）
#   grant 时若玩家历史满足会立即触发一次 reward——无害（reward 只 revoke 不清 grant，不会循环）
advancement revoke @a only rhythm_axe:jukebox_right_click
advancement revoke @a only rhythm_axe:jukebox_left_click
advancement grant @a[team=player] only rhythm_axe:jukebox_right_click
advancement grant @a[team=player] only rhythm_axe:jukebox_left_click
# 若谱面 teleport 为真，传送到初始位置（spawn_x/y/z/yaw/pitch 标量；旧谱面缺字段时补 0）
# ★ 2026-09-13 先清零再读：store result 失败会保留旧值（上一局的 teleport 标记）→ 谱面未定义 teleport 时会误传送
scoreboard players set #tp_flag play_state 0
execute store result score #tp_flag play_state run data get storage rhythm_axe:runtime teleport
execute if data storage rhythm_axe:runtime spawn_x run data modify storage rhythm_axe:runtime spawn_x set from storage rhythm_axe:runtime spawn_x
execute unless data storage rhythm_axe:runtime spawn_x run data modify storage rhythm_axe:runtime spawn_x set value 0.0d
execute if data storage rhythm_axe:runtime spawn_y run data modify storage rhythm_axe:runtime spawn_y set from storage rhythm_axe:runtime spawn_y
execute unless data storage rhythm_axe:runtime spawn_y run data modify storage rhythm_axe:runtime spawn_y set value 0.0d
execute if data storage rhythm_axe:runtime spawn_z run data modify storage rhythm_axe:runtime spawn_z set from storage rhythm_axe:runtime spawn_z
execute unless data storage rhythm_axe:runtime spawn_z run data modify storage rhythm_axe:runtime spawn_z set value 0.0d
execute unless data storage rhythm_axe:runtime spawn_yaw run data modify storage rhythm_axe:runtime spawn_yaw set value 0.0d
execute unless data storage rhythm_axe:runtime spawn_pitch run data modify storage rhythm_axe:runtime spawn_pitch set value 0.0d
execute if score #tp_flag play_state matches 1 run function rhythm_axe:play/start_of_game/tp_to_spawn with storage rhythm_axe:runtime
# 实体交互距离：游玩期间硬编码 4.5 格（玩家属性 entity_interaction_range，1.21.2+ 无前缀）
# 结束游戏恢复原版 3.0（end_of_game/end_of_game）
execute as @a[team=player] run attribute @s entity_interaction_range base set 4.5

# 给予斧头（默认小木斧lv.1，可由谱面自定义）
scoreboard players set #dbg play_state 4
give @a[team=player] minecraft:stick[\
    item_model="rhythm_axe:axe_idle_0",\
    custom_data={rhythm_axe:1,axe_skin:0},\
    can_break={\
    blocks:[note_block,birch_planks]},\
    item_name={"text":"小木斧lv.1","color":"green"},\
    max_stack_size=1,\
    unbreakable={},\
    tool={\
            can_destroy_blocks_in_creative:false,\
            default_mining_speed:2333.0,\
            rules:[{blocks:[note_block,birch_planks]}]\
         }\
] 1
# 读取 mods 计分板（玩家设置的 mod 开关）到 play_state 同名项（运行期判定系统读取）
#   auto = mods.auto（缺省 0 = 关闭自动模式）；mods 扩展项将来同样在此复制
scoreboard players operation auto play_state = auto mods
# 计分板初始化（含 time 起点计算）
scoreboard players set #dbg play_state 5
function rhythm_axe:play/init_game
scoreboard players set #dbg play_state 6

# ★ 2026-09-05 跨刻排序：main_loop 不再在此直接 schedule。
#   init_game 里的 sort_notes 用 schedule 跨多刻对 notes 按 _birth 排序；
#   排序完成后由 sort_bucket_finish → sort_start_main 启动 main_loop。
#   （否则主循环会在音符还没排好序时就开始生成，游标推进错误。）
# schedule function rhythm_axe:play/main_loop 1t
