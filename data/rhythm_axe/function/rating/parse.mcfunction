#arg:value
$data modify storage rhythm_axe:rating_tmp number set value [$(value)]
execute if data storage rhythm_axe:rating_tmp number[1] run return fail
execute store result score #d rating run data get storage rhythm_axe:rating_tmp number[0] 10
execute unless score #d rating matches 1..999 run return fail
function rhythm_axe:rating/constant
function rhythm_axe:rating/validate with storage rhythm_axe:rating_tmp fmt
