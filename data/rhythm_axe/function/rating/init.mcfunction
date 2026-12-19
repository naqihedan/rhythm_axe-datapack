# 只迁移一次，清除定数后重载不会重新赋值。
execute unless data storage rhythm_axe:rating migrated if data storage rhythm_axe:maps.lament_rain id unless data storage rhythm_axe:maps.lament_rain rating_constant run function rhythm_axe:rating/seed {id:"lament_rain",constant:55}
execute unless data storage rhythm_axe:rating migrated if data storage rhythm_axe:maps.goodworld id unless data storage rhythm_axe:maps.goodworld rating_constant run function rhythm_axe:rating/seed {id:"goodworld",constant:40}
execute unless data storage rhythm_axe:rating migrated if data storage rhythm_axe:maps.mobilys id unless data storage rhythm_axe:maps.mobilys rating_constant run function rhythm_axe:rating/seed {id:"mobilys",constant:25}
data modify storage rhythm_axe:rating migrated set value 1b
scoreboard objectives add rating_ready dummy
scoreboard players set #unit rating 2400
scoreboard players set #cent rating 240
data modify storage rhythm_axe:rating_tmp alphabet set value {"0":48,"1":49,"2":50,"3":51,"4":52,"5":53,"6":54,"7":55,"8":56,"9":57,"-":45,".":46,"/":47,"_":95,"a":97,"b":98,"c":99,"d":100,"e":101,"f":102,"g":103,"h":104,"i":105,"j":106,"k":107,"l":108,"m":109,"n":110,"o":111,"p":112,"q":113,"r":114,"s":115,"t":116,"u":117,"v":118,"w":119,"x":120,"y":121,"z":122}
function rhythm_axe:rating/rebuild
