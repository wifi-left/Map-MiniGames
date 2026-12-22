##
## 幽匿潜行：清理全部玩家的本游戏标签、计分项、物品与进度
##
clear @a *[custom_data~{sculk_fire_charge:1b}]
clear @a *[custom_data~{sculk_weapon:1b}]
tag @a remove sculk.play
tag @a remove sculk.escaped
tag @a remove sculk.dead
tag @a remove sculk.gem.owner
tag @a remove sculk.rank.cur
tag @a remove sculk.disp.done
tag @a remove sculk.disp.pick
scoreboard players reset @a sculk.gems
scoreboard players reset @a sculk.order
scoreboard players reset @a sculk.rank
scoreboard players reset @a sculk.respawn
scoreboard players reset @a sculk.respawn_sec
advancement revoke @a only sculk/warden_melee
advancement revoke @a only sculk/warden_sonic
advancement revoke @a only sculk/mob_hit_heavy
advancement revoke @a only sculk/mob_hit_light
advancement revoke @a only sculk/use_fire_charge
