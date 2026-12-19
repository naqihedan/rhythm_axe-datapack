# load/objectives_note_core：计分板注册 —— 音符实体核心（判定时刻 / 配对 / 寿命 / 保护 / 点击）
# 音符寿命（交互实体存储，每刻递减，M2-B）
scoreboard objectives add note_life dummy
# 判定保护状态与记录寿命（交互实体存储，M2-C）
scoreboard objectives add note_protect dummy
scoreboard objectives add note_recorded_life dummy
# 音符活跃标记（出生 tick 不递减，M2-C）
scoreboard objectives add note_active dummy
# 展示实体"上一刻视觉位置"（交互实体解耦延迟用，每实体存储 ×100，M2-C）
scoreboard objectives add note_prev_x dummy
scoreboard objectives add note_prev_y dummy
scoreboard objectives add note_prev_z dummy
# 通用实体点击标记（交互实体存储，advancement 触发 + UUID 匹配后 +1；唱片机判定等消费，M2-E）
scoreboard objectives add interacted dummy
