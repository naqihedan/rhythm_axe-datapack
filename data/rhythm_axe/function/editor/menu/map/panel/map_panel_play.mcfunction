tellraw @s [{"text":"◆ 初始位置","color":"yellow","bold":true},{"text":" ─────────────","color":"dark_gray","bold":false}]
execute store result score #temp editor run data get storage rhythm_axe:maps.editor panel_temp.teleport
execute if score #temp editor matches 1 run tellraw @s [{"text":"传送玩家  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 10601"},"hover_event":{"action":"show_text","value":"关闭传送"}},{"text":" 是 ","color":"gold"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10602"},"hover_event":{"action":"show_text","value":"开启传送"}},{"text":"  [传送至初始位置]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10603"},"hover_event":{"action":"show_text","value":"无条件传送到谱面初始位置"}}]
execute unless score #temp editor matches 1 run tellraw @s [{"text":"传送玩家  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 10601"},"hover_event":{"action":"show_text","value":"关闭传送"}},{"text":" 否 ","color":"gold"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10602"},"hover_event":{"action":"show_text","value":"开启传送"}},{"text":"  [传送至初始位置]","color":"aqua","click_event":{"action":"run_command","command":"/trigger editor_click set 10603"},"hover_event":{"action":"show_text","value":"无条件传送到谱面初始位置"}}]
# 初始位置一行三轴（一位小数显示，去 d 后缀；负零加前导 -）
# ★ 修负数值颠倒/补数：/= 向下取整、%= floorMod，直接拆分负数会错位；改为绝对值拆分 + 独立符号。
execute store result score #vx editor run data get storage rhythm_axe:maps.editor panel_temp.spawn_x 1000
execute store result score #vy editor run data get storage rhythm_axe:maps.editor panel_temp.spawn_y 1000
execute store result score #vz editor run data get storage rhythm_axe:maps.editor panel_temp.spawn_z 1000
scoreboard players set #vxneg editor 0
execute if score #vx editor matches ..-1 run scoreboard players set #vxneg editor 1
scoreboard players operation #vxi editor = #vx editor
execute if score #vxi editor matches ..-1 run scoreboard players operation #vxi editor *= -1 const
scoreboard players operation #vxf editor = #vxi editor
scoreboard players operation #vxi editor /= 1000 const
scoreboard players operation #vxf editor %= 1000 const
scoreboard players operation #vxf editor /= 100 const
scoreboard players set #nx editor 0
execute if score #vxneg editor matches 1 if score #vxi editor matches 0 run scoreboard players set #nx editor 1
execute if score #vxneg editor matches 1 run scoreboard players operation #vxi editor *= -1 const
scoreboard players set #vyneg editor 0
execute if score #vy editor matches ..-1 run scoreboard players set #vyneg editor 1
scoreboard players operation #vyi editor = #vy editor
execute if score #vyi editor matches ..-1 run scoreboard players operation #vyi editor *= -1 const
scoreboard players operation #vyf editor = #vyi editor
scoreboard players operation #vyi editor /= 1000 const
scoreboard players operation #vyf editor %= 1000 const
scoreboard players operation #vyf editor /= 100 const
scoreboard players set #ny editor 0
execute if score #vyneg editor matches 1 if score #vyi editor matches 0 run scoreboard players set #ny editor 1
execute if score #vyneg editor matches 1 run scoreboard players operation #vyi editor *= -1 const
scoreboard players set #vzneg editor 0
execute if score #vz editor matches ..-1 run scoreboard players set #vzneg editor 1
scoreboard players operation #vzi editor = #vz editor
execute if score #vzi editor matches ..-1 run scoreboard players operation #vzi editor *= -1 const
scoreboard players operation #vzf editor = #vzi editor
scoreboard players operation #vzi editor /= 1000 const
scoreboard players operation #vzf editor %= 1000 const
scoreboard players operation #vzf editor /= 100 const
scoreboard players set #nz editor 0
execute if score #vzneg editor matches 1 if score #vzi editor matches 0 run scoreboard players set #nz editor 1
execute if score #vzneg editor matches 1 run scoreboard players operation #vzi editor *= -1 const
function rhythm_axe:editor/menu/map/ops/map_spawn_row
# 角度向零取整
execute store result score #v editor run data get storage rhythm_axe:maps.editor panel_temp.spawn_yaw 1000
scoreboard players set #vneg editor 0
execute if score #v editor matches ..-1 run scoreboard players set #vneg editor 1
scoreboard players operation #vi editor = #v editor
execute if score #vi editor matches ..-1 run scoreboard players operation #vi editor *= -1 const
scoreboard players operation #vi editor /= 1000 const
execute if score #vneg editor matches 1 run scoreboard players operation #vi editor *= -1 const
tellraw @s [{"text":"初始偏航  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 10901"},"hover_event":{"action":"show_text","value":"偏航 −1°，最低 −180°"}},{"text":" ","color":"gold"},{"score":{"name":"#vi","objective":"editor"},"color":"gold"},{"text":"° ","color":"gold"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10902"},"hover_event":{"action":"show_text","value":"偏航 +1°，最高 180°"}}]
execute store result score #v editor run data get storage rhythm_axe:maps.editor panel_temp.spawn_pitch 1000
scoreboard players set #vneg editor 0
execute if score #v editor matches ..-1 run scoreboard players set #vneg editor 1
scoreboard players operation #vi editor = #v editor
execute if score #vi editor matches ..-1 run scoreboard players operation #vi editor *= -1 const
scoreboard players operation #vi editor /= 1000 const
execute if score #vneg editor matches 1 run scoreboard players operation #vi editor *= -1 const
tellraw @s [{"text":"初始俯仰  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 10903"},"hover_event":{"action":"show_text","value":"俯仰 −1°，最低 −90°"}},{"text":" ","color":"gold"},{"score":{"name":"#vi","objective":"editor"},"color":"gold"},{"text":"° ","color":"gold"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 10904"},"hover_event":{"action":"show_text","value":"俯仰 +1°，最高 90°"}}]
tellraw @s [{"text":"[使用玩家位置]","color":"yellow","click_event":{"action":"run_command","command":"/trigger editor_click set 11301"},"hover_event":{"action":"show_text","value":"初始位置设为玩家当前位置（保留 1 位小数）"}},{"text":"  [使用玩家角度]","color":"yellow","click_event":{"action":"run_command","command":"/trigger editor_click set 11302"},"hover_event":{"action":"show_text","value":"角度设为玩家当前朝向（保留整数）"}},{"text":"  [对齐方块中心]","color":"yellow","click_event":{"action":"run_command","command":"/trigger editor_click set 11303"},"hover_event":{"action":"show_text","value":"初始位置 X/Z 对齐到所在方块中心，Y 不变"}}]
tellraw @s [{"text":" "}]
tellraw @s [{"text":"◆ 游玩设置","color":"yellow","bold":true},{"text":" ─────────────","color":"dark_gray","bold":false}]
tellraw @s [{"text":"最大人数  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11001"},"hover_event":{"action":"show_text","value":"人数 -1"}},{"text":" ","color":"gold"},{"nbt":"panel_temp.player_count","storage":"rhythm_axe:maps.editor","color":"gold"},{"text":" ","color":"gold"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11002"},"hover_event":{"action":"show_text","value":"人数 +1"}}]
tellraw @s [{"text":"初始血量  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11101"},"hover_event":{"action":"show_text","value":"血量 -1"}},{"text":" ","color":"gold"},{"nbt":"panel_temp.health","storage":"rhythm_axe:maps.editor","color":"gold"},{"text":" ","color":"gold"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11102"},"hover_event":{"action":"show_text","value":"血量 +1"}}]
# 进度条颜色（0白 1粉 2蓝 3红 4绿 5黄 6紫；bossbar 支持色）
execute store result score #temp editor run data get storage rhythm_axe:maps.editor panel_temp.progress_color
execute if score #temp editor matches 0 run tellraw @s [{"text":"进度条颜色  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11201"},"hover_event":{"action":"show_text","value":"颜色 -1（循环）"}},{"text":" 白 ","color":"white"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11202"},"hover_event":{"action":"show_text","value":"颜色 +1（循环）"}}]
execute if score #temp editor matches 1 run tellraw @s [{"text":"进度条颜色  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11201"},"hover_event":{"action":"show_text","value":"颜色 -1（循环）"}},{"text":" 粉 ","color":"light_purple"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11202"},"hover_event":{"action":"show_text","value":"颜色 +1（循环）"}}]
execute if score #temp editor matches 2 run tellraw @s [{"text":"进度条颜色  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11201"},"hover_event":{"action":"show_text","value":"颜色 -1（循环）"}},{"text":" 蓝 ","color":"blue"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11202"},"hover_event":{"action":"show_text","value":"颜色 +1（循环）"}}]
execute if score #temp editor matches 3 run tellraw @s [{"text":"进度条颜色  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11201"},"hover_event":{"action":"show_text","value":"颜色 -1（循环）"}},{"text":" 红 ","color":"red"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11202"},"hover_event":{"action":"show_text","value":"颜色 +1（循环）"}}]
execute if score #temp editor matches 4 run tellraw @s [{"text":"进度条颜色  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11201"},"hover_event":{"action":"show_text","value":"颜色 -1（循环）"}},{"text":" 绿 ","color":"green"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11202"},"hover_event":{"action":"show_text","value":"颜色 +1（循环）"}}]
execute if score #temp editor matches 5 run tellraw @s [{"text":"进度条颜色  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11201"},"hover_event":{"action":"show_text","value":"颜色 -1（循环）"}},{"text":" 黄 ","color":"yellow"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11202"},"hover_event":{"action":"show_text","value":"颜色 +1（循环）"}}]
execute if score #temp editor matches 6 run tellraw @s [{"text":"进度条颜色  ","color":"gray"},{"text":"[-]","color":"red","click_event":{"action":"run_command","command":"/trigger editor_click set 11201"},"hover_event":{"action":"show_text","value":"颜色 -1（循环）"}},{"text":" 紫 ","color":"dark_purple"},{"text":"[+]","color":"green","click_event":{"action":"run_command","command":"/trigger editor_click set 11202"},"hover_event":{"action":"show_text","value":"颜色 +1（循环）"}}]
tellraw @s [{"text":" "}]
tellraw @s [{"text":"◆ 高级操作","color":"yellow","bold":true},{"text":" ─────────────","color":"dark_gray","bold":false}]
function rhythm_axe:editor/menu/map/panel/map_panel_title with storage rhythm_axe:prop
tellraw @s [{"text":"[重置谱面标题]","color":"red","hover_event":{"action":"show_text","value":"重置前会弹出确认框，保存设置后生效"},"click_event":{"action":"run_command","command":"/trigger editor_click set 11403"}}]
tellraw @s [{"text":" "}]
