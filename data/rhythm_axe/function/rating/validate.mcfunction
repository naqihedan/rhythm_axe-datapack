#arg:whole,frac
$execute if data storage rhythm_axe:rating_tmp {input:"$(whole).$(frac)"} run scoreboard players set #valid rating 1
$execute if score #frac rating matches 0 if data storage rhythm_axe:rating_tmp {input:"$(whole)"} run scoreboard players set #valid rating 1
