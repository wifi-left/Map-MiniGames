##
## 幽匿潜行：玩家中途离场（由 player:cleartags 调用）
##
execute unless score sculk.state state matches 1..99 run return 0
execute unless entity @s[tag=sculk.play] run return 0
tag @s remove sculk.play
tag @s remove sculk.escaped
tag @s remove sculk.dead
tag @s remove sculk.gem.owner
tag @s remove sculk.rank.cur
tag @s remove sculk.disp.done
tag @s remove sculk.disp.pick
scoreboard players reset @s sculk.gems
scoreboard players reset @s sculk.order
scoreboard players reset @s sculk.rank
scoreboard players reset @s sculk.respawn
scoreboard players reset @s sculk.respawn_sec
advancement revoke @s only sculk/warden_melee
advancement revoke @s only sculk/warden_sonic
advancement revoke @s only sculk/mob_hit_heavy
advancement revoke @s only sculk/mob_hit_light
advancement revoke @s only sculk/use_fire_charge
clear @s *[custom_data~{sculk_fire_charge:1b}]
clear @s *[custom_data~{sculk_weapon:1b}]
