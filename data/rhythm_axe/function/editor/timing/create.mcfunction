# 创建时间点：前置 prop.time（起始刻）、prop.bpm（Float）、prop.bpb、prop.tpb

# 可选 prop：judgement_scale（缺省 1）；按 time 升序插入 timing_points
execute unless data storage rhythm_axe:prop time run tellraw @s [{"text":"[编辑器] 缺少时间（prop.time）","color":"red"}]
execute unless data storage rhythm_axe:prop time run return fail
execute unless data storage rhythm_axe:prop bpm run tellraw @s [{"text":"[编辑器] 缺少 bpm（prop.bpm）","color":"red"}]
execute unless data storage rhythm_axe:prop bpm run return fail
execute unless data storage rhythm_axe:prop bpb run tellraw @s [{"text":"[编辑器] 缺少 bpb（prop.bpb）","color":"red"}]
execute unless data storage rhythm_axe:prop bpb run return fail
execute unless data storage rhythm_axe:prop tpb run tellraw @s [{"text":"[编辑器] 缺少 tpb（prop.tpb）","color":"red"}]
execute unless data storage rhythm_axe:prop tpb run return fail

function rhythm_axe:editor/file/begin
data modify storage rhythm_axe:prop cursor set from storage rhythm_axe:maps.editor history_cursor
execute unless data storage rhythm_axe:prop judgement_scale run data modify storage rhythm_axe:prop judgement_scale set value 1
# 类型规范化（宏展开时输出带正确 NBT 后缀；bpm 用 data modify 保留 float 原类型——26.x store result storage 截断小数）
data modify storage rhythm_axe:prop bpm set from storage rhythm_axe:prop bpm
execute store result storage rhythm_axe:prop bpb int 1 run data get storage rhythm_axe:prop bpb
execute store result storage rhythm_axe:prop tpb int 1 run data get storage rhythm_axe:prop tpb
execute store result storage rhythm_axe:prop judgement_scale int 1 run data get storage rhythm_axe:prop judgement_scale
data modify storage rhythm_axe:prop list_name set value "timing_points"
data modify storage rhythm_axe:prop new_time set from storage rhythm_axe:prop time
execute store result storage rhythm_axe:prop new_time int 1 run data get storage rhythm_axe:prop new_time
data modify storage rhythm_axe:prop index set value 0
data remove storage rhythm_axe:prop insert_mode

# 规则：一刻内只能有一个时间点（各自最多 1 个；时间点与事件点可共存）
data modify storage rhythm_axe:prop dup set value 0b
data modify storage rhythm_axe:prop kind set value "时间"
function rhythm_axe:editor/util/check_unique_time with storage rhythm_axe:prop
# ★ 判断 dup 值需用复合标签 {dup:1b}；判断键是否存在（execute if data ... dup）会因键恒存在而误判为真
execute if data storage rhythm_axe:prop {dup:1b} run tellraw @s [{"text":"[编辑器] 该刻已存在时间点，一刻内只能有一个时间点或事件点","color":"red"}]
execute if data storage rhythm_axe:prop {dup:1b} run return fail

function rhythm_axe:editor/util/insert_find with storage rhythm_axe:prop
execute if data storage rhythm_axe:prop {insert_mode:"append"} run function rhythm_axe:editor/timing/create_append with storage rhythm_axe:prop
execute if data storage rhythm_axe:prop {insert_mode:"insert"} run function rhythm_axe:editor/timing/create_insert with storage rhythm_axe:prop
execute unless data storage rhythm_axe:maps.editor op_label run data modify storage rhythm_axe:maps.editor op_label set value "创建时间点"
# ★ 2026-10-29：新时间点的 tpb 与「它之前那一段」不同时，按 tps 比值同步缩放谱面内容
#   （context 由调用方在 create 之前用 rescale/new_ctx 准备好；没有 prop.rescale 时本函数静默返回）
#   ★ 必须放在 file/commit **之前**：让「新增时间点」和「缩放」共用同一个历史快照。
#   ★ 若 rescale 接管（#rs_own=1）⇒ 遍历跨 tick，commit 必须等遍历跑完，此处跳过（由 finish_next 做）。
data modify storage rhythm_axe:maps.editor timing_dirty set value 1b
function rhythm_axe:editor/timing/rescale/run
execute unless score #rs_own editor matches 1 run function rhythm_axe:editor/file/commit
execute unless score #anchor_ok editor matches 1 run return fail
# ★ 创建时间点【不刷新音符】（2026-10-02）：时间点不碰 notes[]，世界里的音符实体无需重建（原先调 editor/refresh 纯属浪费）。
#   但时间点会影响播放头所在段的 judgement_scale → #ed_scale，故只同步这一项（不重建实体）。
function rhythm_axe:editor/judge/scale_sync
# ★ 走 feedback 机制（显示反馈 + 附撤销/重做按钮），供 show_feedback 读取
data modify storage rhythm_axe:maps.editor feedback set value "已创建时间点"

data remove storage rhythm_axe:prop time
data remove storage rhythm_axe:prop bpm
data remove storage rhythm_axe:prop bpb
data remove storage rhythm_axe:prop tpb
data remove storage rhythm_axe:prop judgement_scale
data remove storage rhythm_axe:prop list_name
data remove storage rhythm_axe:prop new_time
data remove storage rhythm_axe:prop index
data remove storage rhythm_axe:prop insert_mode
data remove storage rhythm_axe:prop insert_index
# ★ #rs_own=1 ⇒ 缩放分刻还在跑，prop.cursor 是它的运行期参数（notes_leaf 的宏参数）
#   必须留给 rescale/finish_next 清理，此处不能删 —— 否则宏实例化失败 ⇒ 遍历不收敛。
execute unless score #rs_own editor matches 1 run data remove storage rhythm_axe:prop cursor
data remove storage rhythm_axe:prop dup
data remove storage rhythm_axe:prop kind
