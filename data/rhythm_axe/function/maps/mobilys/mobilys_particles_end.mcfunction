# recycle（4656 刻自动收场，也可手动 /function 立刻收掉）
# ★ 无条件清干净，不依赖「最后一个载体正好跑完 32 刻」：先后顺序不保证时也不会留尾巴
kill @e[type=minecraft:marker,tag=mobilys_particles]
schedule clear rhythm_axe:maps/mobilys/mobilys_particles_maincycle
scoreboard objectives remove mobilys_particles
# storage 不能整份清空（data 命令必须带路径），逐键删：只有 gen / py1 / py2 三个键
data remove storage rhythm_axe:mobilys_particles gen
data remove storage rhythm_axe:mobilys_particles py1
data remove storage rhythm_axe:mobilys_particles py2