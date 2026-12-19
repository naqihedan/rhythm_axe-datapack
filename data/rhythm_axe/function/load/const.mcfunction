# load/const：const 计分板常量表（★ 缺注册的常量会让用到它的那行静默失效）
scoreboard objectives add const dummy
scoreboard players set 1 const 1
scoreboard players set 0 const 0
scoreboard players set -1 const -1
scoreboard players set -2 const -2
scoreboard players set 2 const 2
scoreboard players set 3 const 3
scoreboard players set 4 const 4
scoreboard players set 5 const 5
scoreboard players set 7 const 7
scoreboard players set 10 const 10
scoreboard players set 15 const 15
scoreboard players set 6 const 6
scoreboard players set 8 const 8
scoreboard players set 9 const 9
scoreboard players set 12 const 12
scoreboard players set 16 const 16
scoreboard players set 18 const 18
scoreboard players set 20 const 20
scoreboard players set 24 const 24
scoreboard players set 32 const 32
scoreboard players set 40 const 40
scoreboard players set 49 const 49
scoreboard players set 50 const 50
# ★ 2026-10-29：位置/锁定值精度 0.1 → 0.05，round_score 需要 unit=50 / half=25
scoreboard players set 25 const 25
# ★ 2026-10-29：网格相位 = 500 mod u（grid_setup），500 必须在 const 表里，否则会被读成 0
scoreboard players set 500 const 500
scoreboard players set 4096 const 4096

scoreboard players set 100 const 100
scoreboard players set 1000 const 1000
scoreboard players set 860 const 860
scoreboard players set 360 const 360
scoreboard players set 3600 const 3600
# 玻璃扫掠 CCD 采样步数阈值（(N×50)² = (N×0.5 格 ×100)²；glass_sweep 查表定 N，避免每玻璃每刻调 sqrt）
scoreboard players set 2500 const 2500
scoreboard players set 10000 const 10000
scoreboard players set 22500 const 22500
scoreboard players set 40000 const 40000
scoreboard players set 62500 const 62500
scoreboard players set 90000 const 90000
scoreboard players set 122500 const 122500
scoreboard players set 160000 const 160000
scoreboard players set 202500 const 202500
scoreboard players set 250000 const 250000
scoreboard players set 302500 const 302500
scoreboard players set 360000 const 360000
scoreboard players set 422500 const 422500
scoreboard players set 490000 const 490000
scoreboard players set 562500 const 562500
scoreboard players set 5000 const 5000
# ★ 2026-10-01 刻→时间显示（分:秒.百分秒）用：6000 百分秒 = 1 分（见 editor/util/tick_to_time）
#   缺注册的后果见《AI常见问题》：使用该常量的那行会静默失效
scoreboard players set 6000 const 6000
scoreboard players set 10000 const 10000
# ★ 2026-09-15 混凝土一条曲线模型用：(g+gt)×Δ 再 /20000 求长条中心（漏注册会让那行静默失败 → 中心值暴涨）
scoreboard players set 20000 const 20000
scoreboard players set 2812 const 2812
scoreboard players set 10006 const 10006
scoreboard players set 15708 const 15708
# π/180×10000 ≈ 174.533（度→弧度×10000 换算，轴角旋转快路径用）
scoreboard players set 17453 const 17453
scoreboard players set 57296 const 57296
scoreboard players set 100000 const 100000
scoreboard players set -10 const -10
scoreboard players set -100 const -100
scoreboard players set 180 const 180
scoreboard players set -180 const -180
