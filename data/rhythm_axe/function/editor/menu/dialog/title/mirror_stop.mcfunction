execute store result score #title_position editor run data get storage rhythm_axe:title_editor interval[0].position
scoreboard players set #title_mirror editor 100
scoreboard players operation #title_mirror editor -= #title_position editor
execute store result storage rhythm_axe:title_editor interval[0].position int 1 run scoreboard players get #title_mirror editor
data modify storage rhythm_axe:title_editor draft.stops prepend from storage rhythm_axe:title_editor interval[0]
data remove storage rhythm_axe:title_editor interval[0]
execute if data storage rhythm_axe:title_editor interval[0] run function rhythm_axe:editor/menu/dialog/title/mirror_stop
