#arg:field,whole,frac
$execute if score #frac rating matches ..9 run data modify storage rhythm_axe:rating_tmp $(field) set value "$(whole).0$(frac)"
$execute if score #frac rating matches 10.. run data modify storage rhythm_axe:rating_tmp $(field) set value "$(whole).$(frac)"
