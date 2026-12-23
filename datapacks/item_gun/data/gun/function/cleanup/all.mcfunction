# 清空全部枪械弹丸并清理标签/计分项残留
execute as @e[tag=gun.projectile,type=marker] run function gun:projectile/remove
kill @e[tag=gun.vanilla]
kill @e[tag=gun.vec,type=marker]
tag @e[tag=gun.current] remove gun.current
tag @e[tag=gun.cand] remove gun.cand
tag @e[tag=gun.ok] remove gun.ok
tag @e[tag=gun.new] remove gun.new
tag @e[tag=gun.vec] remove gun.vec
tag @e[tag=gun.ally.1] remove gun.ally.1
tag @e[tag=gun.ally.2] remove gun.ally.2
tag @e[tag=gun.ally.3] remove gun.ally.3
tag @e[tag=gun.ally.4] remove gun.ally.4
tag @e[tag=gun.ally.5] remove gun.ally.5
tag @e[tag=gun.ally.6] remove gun.ally.6
tag @e[tag=gun.ally.7] remove gun.ally.7
tag @e[tag=gun.ally.8] remove gun.ally.8
scoreboard players set #slot1 gun.slot 0
scoreboard players set #slot2 gun.slot 0
scoreboard players set #slot3 gun.slot 0
scoreboard players set #slot4 gun.slot 0
scoreboard players set #slot5 gun.slot 0
scoreboard players set #slot6 gun.slot 0
scoreboard players set #slot7 gun.slot 0
scoreboard players set #slot8 gun.slot 0
scoreboard players reset * gun.hitid
scoreboard players set #gun.next gun.id 0
return 1
