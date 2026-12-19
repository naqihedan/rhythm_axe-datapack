# load/objectives_play：计分板注册 —— 游玩状态 / 网络补偿（net、lag_rtt_manual）/ mod 开关
scoreboard objectives add play_state dummy
scoreboard objectives add score_calculate dummy
scoreboard objectives add options dummy
# net：每位玩家的 RTT（毫秒），由 rhythm_axe_mod 每 20 刻写入（数据包只读，多人判定延迟补偿用）
#   没装 mod / 旧版 mod 时该计分项恒缺 ⇒ 补偿刻数算成 0，判定行为与补偿前完全一致
scoreboard objectives add net dummy
# lag_rtt_manual：手动覆盖该玩家的 RTT（毫秒；不设 = 自动读 net）
#   用于没法自动测量的场合（房主没装 mod）或想现场 A/B 调参；换算同 net：(值+30)/50，clamp 0..4
#   用法：/scoreboard players set <玩家> lag_rtt_manual <毫秒>（0 = 该玩家不补偿；想固定 N 刻填 50N-30）
scoreboard objectives add lag_rtt_manual dummy
# mods 计分板（玩家开始游戏前设置的 mod 开关；start 时复制到 play_state 同名项）
#   auto：1=自动模式（auto 接管判定，玩家不能判定）
scoreboard objectives add mods dummy
# 游戏模组开关（mods 计分板；目前只有 auto = 自动模式）兜底为 0（关）——
#   开局时 play/start_of_game/start 复制到 play_state 同名项（判定系统读 play_state.auto）
execute unless score auto mods matches 0..1 run scoreboard players set auto mods 0
