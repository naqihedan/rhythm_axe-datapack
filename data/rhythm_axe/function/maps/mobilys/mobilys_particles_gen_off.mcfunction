# 暂停生成（谱面第 3781 / 4008 / 4248 刻的事件指向本文件）
# 只关「生成」：已在飞的载体继续飞完 32 刻寿命 ⇒ 暂停段自然淡出，不会僵在半空
# ★ 幂等：重复触发只是把开关再置一次 0，不会报错、不会叠加
data modify storage rhythm_axe:mobilys_particles gen set value 0b