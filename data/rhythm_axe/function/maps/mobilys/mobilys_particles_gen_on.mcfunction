# 继续生成（谱面第 3816 / 4074 / 4476 刻的事件指向本文件）
# ★ 幂等：重复触发只是把开关再置一次 1
# ★ 若本事件先于 3408 被触发（拖进度条从中间开始），storage 会被写进一个粒子段不会读的键；
#   3408 的 init 会无条件把它复位，所以不会留下「上一局的暂停」污染下一局
data modify storage rhythm_axe:mobilys_particles gen set value 1b