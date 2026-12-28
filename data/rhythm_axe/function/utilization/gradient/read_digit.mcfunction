data modify storage rhythm_axe:gradient digit set string storage rhythm_axe:gradient hex 0 1
data modify storage rhythm_axe:gradient hex set string storage rhythm_axe:gradient hex 1
scoreboard players set #grad_digit editor -1
execute if data storage rhythm_axe:gradient {digit:"0"} run scoreboard players set #grad_digit editor 0
execute if data storage rhythm_axe:gradient {digit:"1"} run scoreboard players set #grad_digit editor 1
execute if data storage rhythm_axe:gradient {digit:"2"} run scoreboard players set #grad_digit editor 2
execute if data storage rhythm_axe:gradient {digit:"3"} run scoreboard players set #grad_digit editor 3
execute if data storage rhythm_axe:gradient {digit:"4"} run scoreboard players set #grad_digit editor 4
execute if data storage rhythm_axe:gradient {digit:"5"} run scoreboard players set #grad_digit editor 5
execute if data storage rhythm_axe:gradient {digit:"6"} run scoreboard players set #grad_digit editor 6
execute if data storage rhythm_axe:gradient {digit:"7"} run scoreboard players set #grad_digit editor 7
execute if data storage rhythm_axe:gradient {digit:"8"} run scoreboard players set #grad_digit editor 8
execute if data storage rhythm_axe:gradient {digit:"9"} run scoreboard players set #grad_digit editor 9
execute if data storage rhythm_axe:gradient {digit:"A"} run scoreboard players set #grad_digit editor 10
execute if data storage rhythm_axe:gradient {digit:"a"} run scoreboard players set #grad_digit editor 10
execute if data storage rhythm_axe:gradient {digit:"B"} run scoreboard players set #grad_digit editor 11
execute if data storage rhythm_axe:gradient {digit:"b"} run scoreboard players set #grad_digit editor 11
execute if data storage rhythm_axe:gradient {digit:"C"} run scoreboard players set #grad_digit editor 12
execute if data storage rhythm_axe:gradient {digit:"c"} run scoreboard players set #grad_digit editor 12
execute if data storage rhythm_axe:gradient {digit:"D"} run scoreboard players set #grad_digit editor 13
execute if data storage rhythm_axe:gradient {digit:"d"} run scoreboard players set #grad_digit editor 13
execute if data storage rhythm_axe:gradient {digit:"E"} run scoreboard players set #grad_digit editor 14
execute if data storage rhythm_axe:gradient {digit:"e"} run scoreboard players set #grad_digit editor 14
execute if data storage rhythm_axe:gradient {digit:"F"} run scoreboard players set #grad_digit editor 15
execute if data storage rhythm_axe:gradient {digit:"f"} run scoreboard players set #grad_digit editor 15
execute if score #grad_digit editor matches 0..15 run return 1
return fail
