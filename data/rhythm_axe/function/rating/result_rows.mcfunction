# 结算界面玩家成绩行（逐行弹出 result_rows[0] 渲染）。
# 队列由 score_calculate 初始化、play/highscore/write_leaf → rating/result_row 逐人追加（顺序 = 名单顺序）。
execute if data storage rhythm_axe:rating_tmp result_rows[0] run function rhythm_axe:rating/result_line
data remove storage rhythm_axe:rating_tmp result_rows[0]
execute if data storage rhythm_axe:rating_tmp result_rows[0] run function rhythm_axe:rating/result_rows