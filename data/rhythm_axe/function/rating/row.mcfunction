#arg:id
$data modify storage rhythm_axe:prop src set value "rhythm_axe:maps.$(id)"
data modify storage rhythm_axe:prop title set value "(无标题)"
$data modify storage rhythm_axe:prop title set from storage rhythm_axe:maps.$(id) title
execute if data storage rhythm_axe:prop {title:""} run data modify storage rhythm_axe:prop title set value "(无标题)"
function rhythm_axe:utilization/title_comp with storage rhythm_axe:prop
data modify storage rhythm_axe:rating_tmp rows[0].title_comp set from storage rhythm_axe:prop title_comp
function rhythm_axe:rating/line with storage rhythm_axe:rating_tmp rows[0]
data remove storage rhythm_axe:prop title
data remove storage rhythm_axe:prop src
data remove storage rhythm_axe:prop title_comp
