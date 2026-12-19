# 发射一组：左右各 1 个载体（x=1.5 / x=-4.5，两堵侧墙在 x=-6 / x=2，各距墙 0.5 格），都从 z=28.5 起步
#
# 高度「假随机」：不真随机，用固定置换算出来 —— 观感够散，且完全可复现、不耗随机数、不吃 mspt
#   h = (idx × 7) mod 16 ⇒ 因 7 与 16 互质，这是 0..15 的一个置换
#   y = 0.3 + h × 0.17   ⇒ 0.300 ~ 2.850（正好铺满玻璃墙 y=0..2 的垂直范围）
#   同侧同时在飞的载体数 = 寿命 32 刻 ÷ 每 8 刻一发 = 4 个，
#   高度表有 16 级且在 4 个并发时逐波跳变 ⇒ 同一面墙上不会出现两条粒子流叠在同一高度
#   另一侧取 idx+8 再置换（错开半圈），两侧节奏错位、不镜像

scoreboard players add #wave mobilys_particles 1

scoreboard players operation #idx mobilys_particles = #wave mobilys_particles
scoreboard players operation #idx mobilys_particles %= #sixteen mobilys_particles

scoreboard players operation #h1 mobilys_particles = #idx mobilys_particles
scoreboard players operation #h1 mobilys_particles *= #seven mobilys_particles
scoreboard players operation #h1 mobilys_particles %= #sixteen mobilys_particles

scoreboard players operation #h2 mobilys_particles = #idx mobilys_particles
scoreboard players add #h2 mobilys_particles 8
scoreboard players operation #h2 mobilys_particles *= #seven mobilys_particles
scoreboard players operation #h2 mobilys_particles %= #sixteen mobilys_particles

# y 用 0.001 为单位的整数算，最后再 × 0.001 存成 double
scoreboard players operation #y1 mobilys_particles = #h1 mobilys_particles
scoreboard players operation #y1 mobilys_particles *= #c170 mobilys_particles
scoreboard players operation #y1 mobilys_particles += #c300 mobilys_particles
scoreboard players operation #y2 mobilys_particles = #h2 mobilys_particles
scoreboard players operation #y2 mobilys_particles *= #c170 mobilys_particles
scoreboard players operation #y2 mobilys_particles += #c300 mobilys_particles

execute store result storage rhythm_axe:mobilys_particles py1 double 0.001 run scoreboard players get #y1 mobilys_particles
execute store result storage rhythm_axe:mobilys_particles py2 double 0.001 run scoreboard players get #y2 mobilys_particles
function rhythm_axe:maps/mobilys/mobilys_particles_summon with storage rhythm_axe:mobilys_particles