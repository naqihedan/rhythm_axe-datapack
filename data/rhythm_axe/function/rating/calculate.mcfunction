# 输入 #d（定数×10）、#p。输出 #r（Rating×24000）、grade。每分斜率为 3/4/6/12。
scoreboard players set #r rating 0
data modify storage rhythm_axe:rating_tmp grade set value "Failed"
execute if score #p rating matches ..79999 run return 0
scoreboard players operation #r rating = #p rating
execute if score #p rating matches 80000..87999 run function rhythm_axe:rating/segment {start:80000,slope:3,offset:-48000,grade:"C"}
execute if score #p rating matches 88000..93999 run function rhythm_axe:rating/segment {start:88000,slope:4,offset:-24000,grade:"B"}
execute if score #p rating matches 94000..97999 run function rhythm_axe:rating/segment {start:94000,slope:6,offset:0,grade:"A"}
execute if score #p rating matches 98000..99999 run function rhythm_axe:rating/segment {start:98000,slope:12,offset:24000,grade:"S"}
execute if score #p rating matches 100000.. run scoreboard players set #r rating 48000
execute if score #p rating matches 100000.. run data modify storage rhythm_axe:rating_tmp grade set value "SS"
scoreboard players operation #base rating = #d rating
scoreboard players operation #base rating *= #unit rating
scoreboard players operation #r rating += #base rating
execute if score #r rating matches ..-1 run scoreboard players set #r rating 0
