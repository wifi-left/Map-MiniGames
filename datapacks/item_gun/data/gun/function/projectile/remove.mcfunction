# 移除当前弹丸 marker 并释放队伍槽位/清理计分项
scoreboard players set #gun.slot temp 0
execute store result score #gun.slot temp run data get entity @s data.team_slot
function gun:util/release_slot
scoreboard players reset @s gun.id
scoreboard players reset @s gun.owner0
scoreboard players reset @s gun.owner1
scoreboard players reset @s gun.owner2
scoreboard players reset @s gun.owner3
kill @s
return 1
