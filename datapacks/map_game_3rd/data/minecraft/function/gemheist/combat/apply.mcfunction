## 执行者 = 受害者（@s）；攻击者为附近带 gemheist.hit.atk 的玩家
execute unless entity @s[tag=gemheist.play,gamemode=adventure] run return 0
execute if entity @s[tag=gemheist.protect] run return 0

## 生命 ≤5 时本次命中直接击倒（不施加致死伤害；读条被打断由击倒流程通知双方）
execute store result score gemheist.hp temp run data get entity @s Health 100
execute if score gemheist.hp temp matches ..550 run return run function minecraft:gemheist/combat/knockdown
execute if entity @s[tag=gemheist.channel] run function minecraft:gemheist/steal/interrupt_hurt

## 固定 5 点伤害（gemheist_melee 无视受击无敌帧与抗性）；击退沿用原版攻击击退
damage @s 5 minecraft:gemheist_melee by @a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1]
playsound minecraft:entity.player.attack.strong player @s ~ ~ ~ 1 1 1
