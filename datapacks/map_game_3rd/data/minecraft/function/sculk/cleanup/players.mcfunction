##
## 幽匿潜行：清理仍在队伍中的玩家本游戏标签、计分项、物品与进度（已移至派对队伍的玩家不在此处理）
##
clear @a[team=sculk] *[custom_data~{sculk_fire_charge:1b}]
clear @a[team=sculk] *[custom_data~{sculk_weapon:1b}]
tag @a[team=sculk] remove sculk.escaped
tag @a[team=sculk] remove sculk.dead
tag @a[team=sculk] remove sculk.gem.owner
tag @a[team=sculk] remove sculk.rank.cur
tag @a[team=sculk] remove sculk.disp.done
tag @a[team=sculk] remove sculk.disp.pick
scoreboard players reset @a[team=sculk] sculk.gems
scoreboard players reset @a[team=sculk] sculk.order
scoreboard players reset @a[team=sculk] sculk.rank
scoreboard players reset @a[team=sculk] sculk.respawn
scoreboard players reset @a[team=sculk] sculk.respawn_sec
advancement revoke @a[team=sculk] only sculk/warden_melee
advancement revoke @a[team=sculk] only sculk/warden_sonic
advancement revoke @a[team=sculk] only sculk/mob_hit_heavy
advancement revoke @a[team=sculk] only sculk/mob_hit_light
advancement revoke @a[team=sculk] only sculk/use_fire_charge
