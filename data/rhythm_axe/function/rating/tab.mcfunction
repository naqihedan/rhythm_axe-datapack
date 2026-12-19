#arg:cents,total
scoreboard players set @s rating_ready 1
$scoreboard players set @s rating $(cents)
$scoreboard players display numberformat @s rating fixed {"text":"$(total)","color":"aqua"}
