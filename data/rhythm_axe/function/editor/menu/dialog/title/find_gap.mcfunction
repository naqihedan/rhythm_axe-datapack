execute store result score #title_left editor run data get storage rhythm_axe:title_editor interval[0].position
execute store result score #title_right editor run data get storage rhythm_axe:title_editor interval[1].position
scoreboard players operation #title_right editor -= #title_left editor
execute if score #title_right editor > #title_gap editor run function rhythm_axe:editor/menu/dialog/title/take_gap
data remove storage rhythm_axe:title_editor interval[0]
execute if data storage rhythm_axe:title_editor interval[1] run function rhythm_axe:editor/menu/dialog/title/find_gap
