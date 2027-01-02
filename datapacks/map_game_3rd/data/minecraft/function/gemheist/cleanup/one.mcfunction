##
## 宝石大劫案：清理单个玩家的本模块标签、属性、计分与进度（执行者=玩家）
##
attribute @s minecraft:attack_damage base reset
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
tag @s remove gemheist.channel
tag @s remove gemheist.stealcd
tag @s remove gemheist.dead
tag @s remove gemheist.protect
tag @s remove gemheist.clicker
tag @s remove gemheist.pick.ok
tag @s remove gemheist.steal.ok
tag @s remove gemheist.hit.atk
tag @s remove gemheist.hit.vic
tag @s remove gemheist.hit.choose
tag @s remove gemheist.stolen.holder
tag @s remove gemheist.stolen.lost
scoreboard players reset @s gemheist.t
scoreboard players reset @s gemheist.code
advancement revoke @s only gemheist/melee_hit
advancement revoke @s only gemheist/hurt_player
