#arg:key,name
# 结算界面「玩家行」收集：每位参与者一行（名称 - 总 Rating - 增减量）。
# 由 play/highscore/write_leaf 逐人调用（顺序 = 名单顺序），result_rows 由 result_display 逐行弹出渲染。
# rating 未计算（auto / 未完成 / 未定级 / 人数不符 ⇒ results 里只有 reason）→ 该行只有 name，渲染成灰色「—」。
data remove storage rhythm_axe:rating_tmp result_row
$data modify storage rhythm_axe:rating_tmp result_row.name set value "$(name)"
$execute if data storage rhythm_axe:rating_tmp results."$(key)" unless data storage rhythm_axe:rating_tmp results."$(key)".reason run data modify storage rhythm_axe:rating_tmp result_row merge from storage rhythm_axe:rating_tmp results."$(key)"
data modify storage rhythm_axe:rating_tmp result_rows append from storage rhythm_axe:rating_tmp result_row
data remove storage rhythm_axe:rating_tmp result_row