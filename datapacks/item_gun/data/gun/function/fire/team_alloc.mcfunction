# 按枪手队伍分配一个 1..8 的队伍标签槽位，结果存入 #alloc gun.slot（0=无队伍/无可用槽位）
scoreboard players set #alloc gun.slot 0
data modify storage gun:tmp team set value ""
data modify storage gun:tmp team set from entity @s Team
execute unless data storage gun:tmp {team:""} run function gun:fire/team_slot_macro with storage gun:tmp
return 1
