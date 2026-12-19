# load/trigger_channels：聊天栏点击通道（trigger 类型）—— 编辑器 / 菜单 / 游玩
# 编辑器聊天栏点击通道（trigger 类型：点击 run_command 执行 /trigger 不弹确认窗）
scoreboard objectives add editor_click trigger
scoreboard players enable @a editor_click
# 菜单系统（聊天栏菜单 UI，独立于编辑器与游玩系统）：自己的 trigger 通道 + 临时分数板 menu
scoreboard objectives add menu dummy
scoreboard objectives add menu_click trigger
scoreboard players enable @a menu_click
# 游玩系统聊天栏点击通道（结算界面的【重新开始】/【返回选曲】）：自己的 trigger，不占编辑器/菜单的
#   值：101 重新开始 / 102 返回选曲，分发在 play/end_of_game/consume
scoreboard objectives add play_click trigger
scoreboard players enable @a play_click
